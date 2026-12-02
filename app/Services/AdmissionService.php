<?php
namespace App\Services;

use App\Core\DB;

/**
 * Admission letter issuance and printable PDF generation.
 *
 * A letter is issued as soon as an enrollment exists. Payment status is not a
 * prerequisite: paid courses receive a provisional admission letter while the
 * payment reference is still being verified.
 */
final class AdmissionService
{
    /** Issue an admission letter for an enrollment (idempotent and race-safe). */
    public static function issue(int $enrollmentId, ?int $issuedBy = null): ?array
    {
        $existing = DB::one('SELECT * FROM admission_letters WHERE enrollment_id=? LIMIT 1', [$enrollmentId]);
        if ($existing) { return $existing; }

        $enrollment = DB::one(
            'SELECT e.*, c.title AS course_title, c.code AS course_code,
                    CONCAT(u.first_name, " ", u.last_name) AS student_name
             FROM enrollments e
             JOIN courses c ON c.id = e.course_id
             JOIN users u ON u.id = e.student_id
             WHERE e.id = ? LIMIT 1',
            [$enrollmentId]
        );
        if (!$enrollment) { return null; }

        $ownsTransaction = !DB::connect()->inTransaction();
        if ($ownsTransaction) { DB::begin(); }
        try {
            $existing = DB::one('SELECT * FROM admission_letters WHERE enrollment_id=? LIMIT 1', [$enrollmentId]);
            if ($existing) {
                if ($ownsTransaction) { DB::commit(); }
                return $existing;
            }

            $prefix = 'YCBN-ADM-' . date('Y') . '-';
            $last = (int) DB::scalar(
                'SELECT MAX(CAST(SUBSTRING(letter_number,15) AS UNSIGNED)) FROM admission_letters WHERE letter_number LIKE ?',
                [$prefix . '%']
            );
            $next = $last + 1;
            $letterId = 0;

            for ($attempt = 0; $attempt < 5; $attempt++) {
                $number = $prefix . str_pad((string) ($next + $attempt), 4, '0', STR_PAD_LEFT);
                $code = 'ADM-' . strtoupper(bin2hex(random_bytes(6)));
                $stmt = DB::query(
                    'INSERT IGNORE INTO admission_letters
                     (student_id, enrollment_id, course_id, letter_number, verification_code, issued_at, status, created_at, updated_at)
                     VALUES (?, ?, ?, ?, ?, NOW(), "issued", NOW(), NOW())',
                    [
                        $enrollment['student_id'], $enrollmentId, $enrollment['course_id'], $number, $code,
                    ]
                );
                if ($stmt->rowCount() === 1) {
                    $letterId = (int) DB::connect()->lastInsertId();
                    break;
                }
            }

            if ($letterId > 0) {
                DB::query(
                    'INSERT INTO notifications (user_id, title, body, type, link, created_at)
                     VALUES (?, ?, ?, ?, ?, NOW())',
                    [
                        $enrollment['student_id'],
                        'Admission letter ready',
                        'Your admission letter for ' . $enrollment['course_title'] . ' has been generated.',
                        'admission',
                        'student/admission-letters',
                    ]
                );
            }
            if ($ownsTransaction) { DB::commit(); }
        } catch (\Throwable $e) {
            if ($ownsTransaction) { DB::rollback(); }
        }

        return DB::one('SELECT * FROM admission_letters WHERE enrollment_id=? LIMIT 1', [$enrollmentId]);
    }

    /** Return an existing letter or issue one on demand for older enrollments. */
    public static function forEnrollment(int $enrollmentId): ?array
    {
        return self::issue($enrollmentId);
    }

    /** Build the printable admission letter PDF. */
    public static function pdf(int $letterId): Pdf
    {
        $letter = self::data($letterId);
        if (!$letter) { throw new \RuntimeException('Admission letter not found.'); }

        $pdf = new Pdf(false);
        $pdf->setTitle($letter['letter_number']);
        $W = 595.28;
        $H = 841.89;
        $blue = [29, 78, 182];
        $navy = [15, 23, 42];
        $muted = [100, 116, 139];
        $gold = [217, 153, 25];

        $pdf->rect(18, 18, $W - 36, $H - 36, null, [203, 213, 225]);
        $pdf->rect(18, $H - 70, $W - 36, 52, $blue);
        $pdf->text($W / 2, $H - 40, strtoupper(config('app.name')), 19, [255, 255, 255], 'F2', 'center');
        $pdf->text($W / 2, $H - 58, strtoupper((string) config('app.tagline')), 8.5, [191, 219, 254], 'F1', 'center');

        $pdf->text($W - 56, $H - 104, 'Ref: ' . $letter['letter_number'], 10, $navy, 'F2', 'right');
        $pdf->text($W - 56, $H - 122, 'Issued: ' . date_fmt($letter['issued_at']), 10, $muted, 'F1', 'right');
        $pdf->line(56, $H - 136, $W - 56, $H - 136, [203, 213, 225], 1);

        $pdf->text($W / 2, $H - 172, 'A D M I S S I O N   L E T T E R', 17, $blue, 'F2', 'center');
        $pdf->line(170, $H - 186, $W - 170, $H - 186, $gold, 2);

        $pdf->text(58, $H - 220, 'TO', 9, $blue, 'F2');
        $pdf->text(58, $H - 240, $letter['student_name'], 14, $navy, 'F2');
        $pdf->text(58, $H - 258, 'Student ID: ' . ($letter['student_id'] ?: '-'), 10, $muted);
        $pdf->text(58, $H - 276, 'Email: ' . $letter['email'], 10, $muted);
        $address = trim((string) ($letter['address'] ?: ''));
        $location = trim($letter['city'] . ($letter['country'] ? ', ' . $letter['country'] : ''));
        if ($address !== '') { $pdf->text(58, $H - 294, $address, 10, $muted); }
        if ($location !== '') { $pdf->text(58, ($address !== '' ? $H - 312 : $H - 294), $location, 10, $muted); }

        $y = $H - 342;
        self::paragraph($pdf, 58, $y, 'Dear ' . explode(' ', (string) $letter['student_name'])[0] . ',', 78, 11.5, $navy, 18);
        $y -= 4;
        self::paragraph(
            $pdf, 58, $y,
            'We are pleased to confirm your admission to ' . $letter['course_title'] . ' (' . $letter['course_code'] . '). Your place has been reserved following your enrollment request.',
            88, 11, $navy, 17
        );
        $y -= 6;
        self::paragraph(
            $pdf, 58, $y,
            'This letter is issued immediately after enrollment, before payment verification. Your admission remains provisional until the required payment is verified, but no payment is needed for this letter to be valid.',
            88, 11, $navy, 17
        );

        $boxTop = 365;
        $pdf->rect(56, 200, $W - 112, $boxTop - 200, [248, 250, 252], [203, 213, 225]);
        $pdf->text(72, $boxTop - 22, 'PROGRAMME DETAILS', 10, $blue, 'F2');
        $pdf->text(72, $boxTop - 46, 'Programme: ' . $letter['course_title'], 10.5, $navy, 'F2');
        $pdf->text(72, $boxTop - 68, 'Course code: ' . $letter['course_code'] . '     Level: ' . ucwords(str_replace('_', ' ', (string) $letter['level'])), 10, $muted);
        $pdf->text(72, $boxTop - 90, 'Duration: ' . (int) $letter['duration_hours'] . ' hours     Enrolled: ' . date_fmt($letter['enrolled_at']), 10, $muted);
        $status = in_array($letter['payment_status'], ['verified', 'not_required'], true)
            ? 'Confirmed'
            : 'Provisional - payment pending verification';
        $pdf->text(72, $boxTop - 112, 'Admission status: ' . $status, 10, $letter['payment_status'] === 'verified' || $letter['payment_status'] === 'not_required' ? [22, 134, 88] : [180, 110, 12], 'F2');
        if (!empty($letter['instructor_name'])) {
            $pdf->text(72, $boxTop - 134, 'Programme lead: ' . $letter['instructor_name'], 10, $muted);
        }

        $pdf->text(58, 174, 'NEXT STEPS', 9.5, $blue, 'F2');
        $y2 = 156;
        self::paragraph(
            $pdf, 58, $y2,
            'Submit your payment reference in the student portal if you have not already done so. Keep this letter for your records and present it when reporting to the Academy.',
            88, 10.5, $muted, 15
        );

        $pdf->line($W - 300, 120, $W - 70, 120, [148, 163, 184], 1);
        $pdf->text($W - 185, 102, setting('certificate_signatory', config('app.name')), 11, $navy, 'F2', 'center');
        $pdf->text($W - 185, 86, 'Authorised Admissions Officer', 9, $muted, 'F1', 'center');

        $pdf->text($W / 2, 48, config('app.name') . '  |  ' . config('app.phone') . '  |  ' . config('app.email'), 8.5, $muted, 'F1', 'center');
        $pdf->text($W / 2, 34, 'Verification code: ' . $letter['verification_code'], 8.5, $blue, 'F3', 'center');

        return $pdf;
    }

    private static function data(int $letterId): ?array
    {
        return DB::one(
            'SELECT al.*, CONCAT(u.first_name, " ", u.last_name) AS student_name,
                    u.email, sp.student_id, sp.address, sp.city, sp.country,
                    c.title AS course_title, c.code AS course_code,
                    c.duration_hours, c.level,
                    CONCAT(i.first_name, " ", i.last_name) AS instructor_name,
                    e.status AS enrollment_status, e.payment_status, e.enrolled_at
             FROM admission_letters al
             JOIN users u ON u.id = al.student_id
             LEFT JOIN student_profiles sp ON sp.user_id = al.student_id
             JOIN courses c ON c.id = al.course_id
             LEFT JOIN users i ON i.id = c.instructor_id
             JOIN enrollments e ON e.id = al.enrollment_id
             WHERE al.id = ? LIMIT 1',
            [$letterId]
        );
    }

    private static function paragraph(
        Pdf $pdf,
        float $x,
        float &$y,
        string $text,
        int $maxChars,
        float $size,
        array $color,
        float $lineHeight
    ): void {
        foreach (explode("\n", wordwrap($text, $maxChars, "\n", true)) as $line) {
            $pdf->text($x, $y, $line, $size, $color, 'F1');
            $y -= $lineHeight;
        }
    }
}
