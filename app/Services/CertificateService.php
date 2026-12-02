<?php
namespace App\Services;

use App\Core\DB;

/** Certificate issuance and printable PDF generation. */
final class CertificateService
{
    /** Issue a certificate for a completed enrollment (idempotent, concurrency-safe). */
    public static function issue(int $enrollmentId, ?int $issuerId = null): ?array
    {
        $existing = DB::one('SELECT * FROM certificates WHERE enrollment_id=? LIMIT 1', [$enrollmentId]);
        if ($existing) { return $existing; }

        $enrollment = DB::one(
            'SELECT e.*, c.title AS course_title, c.code AS course_code,
                    CONCAT(u.first_name," ",u.last_name) AS student_name
             FROM enrollments e
             JOIN courses c ON c.id=e.course_id
             JOIN users u ON u.id=e.student_id
             WHERE e.id=? LIMIT 1',
            [$enrollmentId]
        );
        if (!$enrollment) { return null; }

        $ownsTransaction = !DB::connect()->inTransaction();
        if ($ownsTransaction) { DB::begin(); }
        try {
            // Re-check inside the transaction: another request may have issued it.
            $existing = DB::one('SELECT * FROM certificates WHERE enrollment_id=? LIMIT 1', [$enrollmentId]);
            if ($existing) {
                if ($ownsTransaction) { DB::commit(); }
                return $existing;
            }

            $year = date('Y');
            $prefix = 'YCBN-CERT-' . $year . '-';
            $last = (int) DB::scalar(
                'SELECT MAX(CAST(SUBSTRING(certificate_number,16) AS UNSIGNED)) FROM certificates WHERE certificate_number LIKE ?',
                [$prefix . '%']
            );
            $next = $last + 1;
            $certificateId = 0;

            // INSERT IGNORE absorbs number/code collisions from simultaneous issuances.
            for ($attempt = 0; $attempt < 5; $attempt++) {
                $number = $prefix . str_pad((string) ($next + $attempt), 4, '0', STR_PAD_LEFT);
                $code = 'VER-' . strtoupper(bin2hex(random_bytes(6)));
                $stmt = DB::query(
                    'INSERT IGNORE INTO certificates
                     (student_id,course_id,enrollment_id,certificate_number,verification_code,completion_date,issued_at,issued_by,status,created_at,updated_at)
                     VALUES (?,?,?,?,?,?,NOW(),?,"active",NOW(),NOW())',
                    [
                        $enrollment['student_id'], $enrollment['course_id'], $enrollmentId, $number, $code,
                        $enrollment['completed_at'] ? substr($enrollment['completed_at'], 0, 10) : date('Y-m-d'),
                        $issuerId,
                    ]
                );
                if ($stmt->rowCount() === 1) {
                    $certificateId = (int) DB::connect()->lastInsertId();
                    break;
                }
            }

            if ($certificateId > 0) {
                DB::query(
                    'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                    [$enrollment['student_id'], 'Certificate issued', 'Your certificate for ' . $enrollment['course_title'] . ' is ready to download.', 'certificate', 'student/certificates']
                );
            }
            if ($ownsTransaction) { DB::commit(); }
        } catch (\Throwable $e) {
            if ($ownsTransaction) { DB::rollback(); }
        }

        // Always return the winning certificate, even if another request won the race.
        return DB::one('SELECT * FROM certificates WHERE enrollment_id=? LIMIT 1', [$enrollmentId]);
    }

    /** Build (but do not send) the printable certificate PDF. */
    public static function pdf(int $certificateId): Pdf
    {
        $cert = DB::one(
            'SELECT cert.*, CONCAT(u.first_name," ",u.last_name) AS student_name,
                    c.title AS course_title, c.code AS course_code,
                    CONCAT(iss.first_name," ",iss.last_name) AS signatory
             FROM certificates cert
             JOIN users u ON u.id=cert.student_id
             JOIN courses c ON c.id=cert.course_id
             LEFT JOIN users iss ON iss.id=cert.issued_by
             WHERE cert.id=? LIMIT 1',
            [$certificateId]
        );
        if (!$cert) { throw new \RuntimeException('Certificate not found.'); }

        $pdf = new Pdf(true);
        $pdf->setTitle($cert['certificate_number']);
        $W = 841.89;
        $H = 595.28;

        // Border and corner accents
        $pdf->rect(18, 18, $W - 36, $H - 36, null, [29, 95, 232]);
        $pdf->rect(26, 26, $W - 52, $H - 52, null, [255, 180, 32]);
        $pdf->rect(18, 18, $W - 36, 12, [29, 95, 232]);
        $pdf->rect(18, $H - 30, $W - 36, 12, [255, 180, 32]);

        $pdf->text($W / 2, $H - 78, strtoupper(config('app.name')), 28, [2, 132, 199], 'F2', 'center');
        $pdf->text($W / 2, $H - 104, 'C E R T I F I C A T E   O F   C O M P L E T I O N', 14, [217, 109, 5], 'F2', 'center');
        $pdf->line(220, $H - 118, $W - 220, $H - 118, [255, 180, 32], 2);

        $pdf->text($W / 2, $H - 158, 'This is proudly presented to', 13, [100, 116, 139], 'F1', 'center');
        $pdf->text($W / 2, $H - 200, $cert['student_name'], 34, [15, 23, 42], 'F2', 'center');
        $pdf->line(255, $H - 212, $W - 255, $H - 212, [203, 213, 225], 1);

        $pdf->text($W / 2, $H - 248, 'for successfully completing the programme', 13, [100, 116, 139], 'F1', 'center');
        $course = mb_strlen($cert['course_title']) > 62 ? mb_substr($cert['course_title'], 0, 59) . '...' : $cert['course_title'];
        $pdf->text($W / 2, $H - 282, $course, 24, [29, 95, 232], 'F2', 'center');
        $pdf->text($W / 2, $H - 306, 'Course code: ' . $cert['course_code'], 11, [100, 116, 139], 'F1', 'center');

        $pdf->text(90, 130, 'Completion date: ' . date_fmt($cert['completion_date']), 11, [71, 85, 105]);
        $pdf->text(90, 108, 'Issued: ' . date_fmt($cert['issued_at']), 11, [71, 85, 105]);
        $pdf->text(90, 86, 'Certificate No: ' . $cert['certificate_number'], 11, [71, 85, 105], 'F3');

        $pdf->line($W - 330, 116, $W - 90, 116, [100, 116, 139], 1);
        $pdf->text($W - 210, 98, $cert['signatory'] ?: setting('certificate_signatory', config('app.name')), 12, [15, 23, 42], 'F2', 'center');
        $pdf->text($W - 210, 80, 'Authorised Signatory', 10, [100, 116, 139], 'F1', 'center');

        $pdf->text($W / 2, 50, 'Verify at: ' . setting('site_name', config('app.name')) . '  |  Code: ' . $cert['verification_code'], 10, [100, 116, 139], 'F3', 'center');
        $pdf->text($W / 2, 34, $cert['status'] === 'revoked' ? 'STATUS: REVOKED' : 'Authentic when verified with the code above', 9, $cert['status'] === 'revoked' ? [190, 18, 60] : [148, 163, 184], 'F1', 'center');

        return $pdf;
    }
}
