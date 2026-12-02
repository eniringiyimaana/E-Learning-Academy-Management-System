<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;
use App\Services\PasswordResetService;

final class SystemController extends Controller
{
    /* ---------------- Global search ---------------- */

    public function search(): void
    {
        $q = trim(query_value('q'));
        $results = ['courses' => [], 'topics' => [], 'announcements' => []];
        if ($q !== '') {
            $like = '%' . str_replace(['%', '_'], ['\\%', '\\_'], $q) . '%';
            $results['courses'] = DB::all(
                'SELECT id,title,code,subtitle FROM courses WHERE status="published" AND (title LIKE ? OR code LIKE ? OR description LIKE ?) LIMIT 20',
                [$like, $like, $like]
            );
            if (auth()->check()) {
                $results['topics'] = DB::all(
                    'SELECT ft.id,ft.title,fc.name AS category_name FROM forum_topics ft
                     JOIN forum_categories fc ON fc.id=ft.category_id
                     WHERE ft.status="open" AND (ft.title LIKE ? OR ft.body LIKE ?) LIMIT 20',
                    [$like, $like]
                );
                $results['announcements'] = DB::all(
                    'SELECT id,title FROM announcements WHERE status="published" AND (title LIKE ? OR content LIKE ?) LIMIT 20',
                    [$like, $like]
                );
            }
        }
        $layout = auth()->check() ? 'dashboard' : 'public';
        $this->render('shared/search', [
            'title' => 'Search', 'active' => 'search', 'q' => $q, 'results' => $results,
        ], $layout);
    }

    public function privacy(): void
    {
        $this->render('public/privacy', [
            'title' => 'Privacy policy', 'active' => 'privacy',
            'text' => setting('privacy_policy', 'We collect only the information needed to deliver teaching, assessment, certification and payment services. Data is stored securely and is never sold. You may request an export or anonymisation of your personal data from your portal.'),
        ], 'public');
    }

    public function terms(): void
    {
        $this->render('public/terms', [
            'title' => 'Terms of service', 'active' => 'terms',
            'text' => setting('terms_of_service', 'Enrolment gives access to the course you selected. Payment must be verified before access to paid materials is activated. Certificates are issued only after the published completion rule and assessment requirements are met.'),
        ], 'public');
    }

    /* ---------------- Permissions ---------------- */

    public function permissionsSave(): void
    {
        $this->csrfOrFail();
        $grants = $_POST['perm'] ?? [];
        try {
            DB::begin();
            DB::query('DELETE FROM role_permissions');
            foreach ($grants as $roleId => $permissions) {
                if (!is_array($permissions)) { continue; }
                foreach ($permissions as $permissionId => $value) {
                    DB::query(
                        'INSERT IGNORE INTO role_permissions (role_id,permission_id) VALUES (?,?)',
                        [(int) $roleId, (int) $permissionId]
                    );
                }
            }
            DB::commit();
            log_activity('update', 'permissions', 'Permission matrix updated', 'warning');
            flash('success', 'Permissions saved and enforced immediately.');
        } catch (\Throwable $e) {
            DB::rollback();
            flash('error', 'Could not save permissions. ' . (config('app.debug') ? $e->getMessage() : ''));
        }
        $this->go('admin/permissions');
    }

    /* ---------------- Email queue ---------------- */

    public function emailQueue(): void
    {
        if (is_post() && ($_POST['do'] ?? '') === 'send') {
            $this->csrfOrFail();
            $to = trim((string) ($_POST['to_email'] ?? ''));
            $subject = trim((string) ($_POST['subject'] ?? ''));
            $body = trim((string) ($_POST['body'] ?? ''));
            if (!filter_var($to, FILTER_VALIDATE_EMAIL) || $subject === '' || $body === '') {
                flash('error', 'Valid recipient, subject and message are required.');
            } else {
                queue_email($to, $subject, $body, null, !empty($_POST['send_at']) ? date('Y-m-d H:i:s', strtotime($_POST['send_at'])) : null);
                flash('success', 'Message queued.');
            }
            $this->go('admin/email-queue');
        }
        [$sql, $params] = TableQuery::where(
            'SELECT eq.*, CONCAT(u.first_name," ",u.last_name) AS recipient
             FROM email_queue eq LEFT JOIN users u ON u.id=eq.user_id ORDER BY eq.id DESC',
            [],
            ['eq.to_email', 'eq.subject', 'u.first_name', 'u.last_name'],
            ['status' => ['column' => 'eq.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/email-queue', [
            'title' => 'Email queue', 'active' => 'admin/email-queue',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Recipient or subject…'],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['pending' => 'Pending', 'sent' => 'Sent', 'failed' => 'Failed'], 'empty' => 'All statuses'],
            ],
        ], 'dashboard');
    }

    public function emailProcess(): void
    {
        $this->csrfOrFail();
        if (!config('app.mail.enabled', false)) {
            flash('warning', 'Email delivery is disabled in config/app.php.');
            $this->go('admin/email-queue');
        }
        $sent = 0; $failed = 0;
        $rows = DB::all('SELECT * FROM email_queue WHERE status="pending" AND (send_at IS NULL OR send_at<=NOW()) ORDER BY id LIMIT 20');
        foreach ($rows as $row) {
            $ok = PasswordResetService::sendRaw($row['to_email'], $row['subject'], $row['body']);
            DB::query(
                'UPDATE email_queue SET status=?, attempts=attempts+1, sent_at=?, error=? WHERE id=?',
                [$ok ? 'sent' : 'failed', $ok ? date('Y-m-d H:i:s') : null, $ok ? null : 'mail() returned false', $row['id']]
            );
            $ok ? $sent++ : $failed++;
        }
        flash('success', "Processed queue: $sent sent, $failed failed.");
        $this->go('admin/email-queue');
    }

    /* ---------------- API tokens and endpoints ---------------- */

    public function apiTokens(): void
    {
        if (is_post() && ($_POST['do'] ?? '') === 'create') {
            $this->csrfOrFail();
            $name = trim((string) ($_POST['name'] ?? 'API client'));
            $token = str_random(48);
            DB::query(
                'INSERT INTO api_tokens (user_id,name,token_hash,expires_at,created_at) VALUES (?,?,?,?,NOW())',
                [auth()->id(), $name, hash('sha256', $token), !empty($_POST['expires_at']) ? date('Y-m-d H:i:s', strtotime($_POST['expires_at'])) : null]
            );
            flash('success', 'Token created. Copy it now — it will not be shown again: ' . $token);
            $this->go('admin/api-tokens');
        }
        [$sql, $params] = TableQuery::where(
            'SELECT at.*, CONCAT(u.first_name," ",u.last_name) AS owner FROM api_tokens at JOIN users u ON u.id=at.user_id ORDER BY at.id DESC',
            [],
            ['at.name', 'u.first_name', 'u.last_name']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/api-tokens', [
            'title' => 'API tokens', 'active' => 'admin/api-tokens',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Name or owner…']],
        ], 'dashboard');
    }

    public function apiTokenRevoke(): void
    {
        $this->csrfOrFail();
        DB::query('UPDATE api_tokens SET status="revoked" WHERE id=?', [$this->int('id')]);
        flash('success', 'Token revoked.');
        $this->go('admin/api-tokens');
    }

    private function apiUser(): ?array
    {
        $header = (string) ($_SERVER['HTTP_AUTHORIZATION'] ?? $_SERVER['REDIRECT_HTTP_AUTHORIZATION'] ?? '');
        if (!str_starts_with($header, 'Bearer ')) { return null; }
        $hash = hash('sha256', trim(substr($header, 7)));
        $token = DB::one(
            'SELECT t.*, u.id AS uid, u.first_name, u.last_name, u.email, r.slug AS role
             FROM api_tokens t JOIN users u ON u.id=t.user_id LEFT JOIN roles r ON r.id=u.role_id
             WHERE t.token_hash=? AND t.status="active" AND u.status="active"
               AND (t.expires_at IS NULL OR t.expires_at>NOW()) LIMIT 1',
            [$hash]
        );
        if (!$token) { return null; }
        DB::query('UPDATE api_tokens SET last_used_at=NOW() WHERE id=?', [$token['id']]);
        return $token;
    }

    public function apiCourses(): void
    {
        if (!$this->apiUser()) { $this->json(['error' => 'Invalid or missing API token'], 401); }
        $rows = DB::all('SELECT id,code,title,slug,level,price,duration_hours,status FROM courses WHERE status="published" ORDER BY id LIMIT 100');
        $this->json(['data' => $rows]);
    }

    public function apiProgress(): void
    {
        $token = $this->apiUser();
        if (!$token) { $this->json(['error' => 'Invalid or missing API token'], 401); }
        $studentId = $this->int('student_id', $token['role'] === 'student' ? (int) $token['uid'] : 0);
        if ($studentId <= 0 || ($token['role'] !== 'student' && !role_is('admin', 'super_admin'))) {
            $this->json(['error' => 'Student scope required'], 403);
        }
        $rows = DB::all(
            'SELECT e.id,e.status,e.progress_percent,c.code,c.title FROM enrollments e JOIN courses c ON c.id=e.course_id WHERE e.student_id=? ORDER BY e.id',
            [$studentId]
        );
        $this->json(['data' => $rows]);
    }

    public function apiEnrollments(): void
    {
        $token = $this->apiUser();
        if (!$token) { $this->json(['error' => 'Invalid or missing API token'], 401); }
        if (!in_array($token['role'], ['admin', 'super_admin', 'instructor'], true)) { $this->json(['error' => 'Forbidden'], 403); }
        $rows = DB::all(
            'SELECT e.id,e.student_id,e.course_id,e.status,e.payment_status,e.progress_percent FROM enrollments e ORDER BY e.id DESC LIMIT 200'
        );
        $this->json(['data' => $rows]);
    }

    /* ---------------- Backups ---------------- */

    public function backups(): void
    {
        $rows = DB::all('SELECT b.*, CONCAT(u.first_name," ",u.last_name) AS created_by_name FROM backups b LEFT JOIN users u ON u.id=b.created_by ORDER BY b.id DESC');
        $this->render('admin/backups', ['title' => 'Backups', 'active' => 'admin/backups', 'rows' => $rows], 'dashboard');
    }

    public function backupCreate(): void
    {
        $this->csrfOrFail();
        $tables = [];
        foreach (DB::all('SHOW TABLES') as $row) { $tables[] = array_values($row)[0]; }
        $sql = "-- YCBN backup " . date('c') . "\nSET FOREIGN_KEY_CHECKS=0;\n";
        foreach ($tables as $table) {
            if (preg_match('/[^A-Za-z0-9_]/', $table)) { continue; }
            $create = DB::one('SHOW CREATE TABLE `' . $table . '`');
            $sql .= "\nDROP TABLE IF EXISTS `" . $table . "`;\n" . array_values($create)[1] . ";\n";
            foreach (DB::all('SELECT * FROM `' . $table . '`') as $row) {
                $cols = array_keys($row);
                $values = [];
                foreach ($row as $value) {
                    if ($value === null) { $values[] = 'NULL'; }
                    elseif (is_numeric($value)) { $values[] = (string) $value; }
                    else { $values[] = "'" . addslashes((string) $value) . "'"; }
                }
                $sql .= 'INSERT INTO `' . $table . '` (`' . implode('`,`', $cols) . '`) VALUES (' . implode(',', $values) . ");\n";
            }
        }
        $sql .= "SET FOREIGN_KEY_CHECKS=1;\n";
        $dir = ROOT . '/storage/backups';
        if (!is_dir($dir)) { @mkdir($dir, 0755, true); }
        $filename = 'ycbn-backup-' . date('Ymd-His') . '-' . str_random(6) . '.sql';
        $bytes = @file_put_contents($dir . '/' . $filename, $sql);
        if ($bytes === false) {
            flash('error', 'Could not write backup file.');
        } else {
            DB::query('INSERT INTO backups (filename,size_bytes,created_by,status,created_at) VALUES (?,?,?,"complete",NOW())', [$filename, $bytes, auth()->id()]);
            log_activity('backup', 'system', 'Database backup created: ' . $filename);
            flash('success', 'Backup created.');
        }
        $this->go('admin/backups');
    }

    public function backupDownload(): void
    {
        $id = $this->int('id');
        $row = DB::one('SELECT * FROM backups WHERE id=?', [$id]);
        if (!$row) { abort(404); }
        $path = ROOT . '/storage/backups/' . basename($row['filename']);
        if (!is_file($path)) { abort(404, 'Backup file is missing.'); }
        header('Content-Type: application/octet-stream');
        header('Content-Disposition: attachment; filename="' . basename($path) . '"');
        header('Content-Length: ' . filesize($path));
        readfile($path);
        exit;
    }

    public function backupDelete(): void
    {
        $this->csrfOrFail();
        $row = DB::one('SELECT * FROM backups WHERE id=?', [$this->int('id')]);
        if ($row) {
            $path = ROOT . '/storage/backups/' . basename($row['filename']);
            if (is_file($path)) { @unlink($path); }
            DB::query('DELETE FROM backups WHERE id=?', [$row['id']]);
        }
        flash('success', 'Backup removed.');
        $this->go('admin/backups');
    }

    /* ---------------- Translations ---------------- */

    public function translations(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT * FROM translations ORDER BY locale, `key`',
            [],
            ['`key`', 'value', 'locale']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/translations', [
            'title' => 'Translations', 'active' => 'admin/translations',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'locales' => config('app.i18n.available', ['en' => 'English']),
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Key or text…']],
        ], 'dashboard');
    }

    public function translationSave(): void
    {
        $this->csrfOrFail();
        $locale = (string) ($_POST['locale'] ?? 'en');
        $key = trim((string) ($_POST['key'] ?? ''));
        $value = trim((string) ($_POST['value'] ?? ''));
        if ($key === '' || !array_key_exists($locale, config('app.i18n.available', ['en' => 'English']))) {
            flash('error', 'Valid language and key are required.');
            $this->go('admin/translations');
        }
        DB::query(
            'INSERT INTO translations (locale,`key`,value,created_at,updated_at) VALUES (?,?,?,NOW(),NOW())
             ON DUPLICATE KEY UPDATE value=VALUES(value), updated_at=NOW()',
            [$locale, $key, $value]
        );
        flash('success', 'Translation saved.');
        $this->go('admin/translations');
    }

    /* ---------------- Scheduled reports ---------------- */

    public function scheduledReports(): void
    {
        $rows = DB::all('SELECT sr.*, CONCAT(u.first_name," ",u.last_name) AS owner FROM scheduled_reports sr LEFT JOIN users u ON u.id=sr.created_by ORDER BY sr.id DESC');
        $types = [
            'students' => 'Student registration', 'enrollment' => 'Course enrollment', 'completion' => 'Course completion',
            'exams' => 'Exam performance', 'assignments' => 'Assignment performance', 'payments' => 'Payment records',
            'revenue' => 'Revenue', 'certificates' => 'Certificate issuance',
        ];
        $this->render('admin/scheduled-reports', [
            'title' => 'Scheduled reports', 'active' => 'admin/scheduled-reports',
            'rows' => $rows, 'types' => $types,
        ], 'dashboard');
    }

    public function scheduledReportSave(): void
    {
        $this->csrfOrFail();
        $name = trim((string) ($_POST['name'] ?? ''));
        $recipient = trim((string) ($_POST['recipient'] ?? ''));
        if ($name === '' || !filter_var($recipient, FILTER_VALIDATE_EMAIL)) {
            flash('error', 'Report name and valid recipient are required.');
            $this->go('admin/scheduled-reports');
        }
        $frequency = in_array($_POST['frequency'] ?? '', ['daily', 'weekly', 'monthly'], true) ? $_POST['frequency'] : 'weekly';
        $next = $frequency === 'daily' ? date('Y-m-d H:i:s', strtotime('+1 day'))
            : ($frequency === 'weekly' ? date('Y-m-d H:i:s', strtotime('+7 days')) : date('Y-m-d H:i:s', strtotime('+1 month')));
        DB::query(
            'INSERT INTO scheduled_reports (name,report_type,frequency,recipient,course_id,status,next_run_at,created_by,created_at,updated_at)
             VALUES (?,?,?,?,?,"active",?,?,NOW(),NOW())',
            [$name, (string) ($_POST['report_type'] ?? 'students'), $frequency, $recipient, $this->int('course_id') ?: null, $next, auth()->id()]
        );
        flash('success', 'Report scheduled.');
        $this->go('admin/scheduled-reports');
    }

    public function scheduledReportRun(): void
    {
        $this->csrfOrFail();
        $rows = DB::all('SELECT * FROM scheduled_reports WHERE status="active" AND (next_run_at IS NULL OR next_run_at<=NOW())');
        foreach ($rows as $row) {
            $counts = [
                'students' => (int) DB::scalar('SELECT COUNT(*) FROM users WHERE role_id=4'),
                'enrollment' => (int) DB::scalar('SELECT COUNT(*) FROM enrollments'),
                'completion' => (int) DB::scalar('SELECT COUNT(*) FROM enrollments WHERE status="completed"'),
                'exams' => (int) DB::scalar('SELECT COUNT(*) FROM exam_attempts WHERE submitted_at IS NOT NULL'),
                'assignments' => (int) DB::scalar('SELECT COUNT(*) FROM assignment_submissions'),
                'payments' => (int) DB::scalar('SELECT COUNT(*) FROM payments'),
                'revenue' => (float) DB::scalar('SELECT COALESCE(SUM(amount),0) FROM payments WHERE status="verified"'),
                'certificates' => (int) DB::scalar('SELECT COUNT(*) FROM certificates'),
            ][$row['report_type']] ?? 0;
            $body = 'Scheduled report: ' . $row['name'] . "\nGenerated: " . date('d M Y H:i') . "\nValue: " . $counts;
            queue_email($row['recipient'], $row['name'], $body, null);
            $frequency = $row['frequency'];
            $next = $frequency === 'daily' ? date('Y-m-d H:i:s', strtotime('+1 day'))
                : ($frequency === 'weekly' ? date('Y-m-d H:i:s', strtotime('+7 days')) : date('Y-m-d H:i:s', strtotime('+1 month')));
            DB::query('UPDATE scheduled_reports SET last_run_at=NOW(), next_run_at=? WHERE id=?', [$next, $row['id']]);
        }
        flash('success', 'Scheduled reports processed and queued for delivery.');
        $this->go('admin/scheduled-reports');
    }

    /* ---------------- Bulk import / export ---------------- */

    public function bulk(): void
    {
        $rows = DB::all('SELECT id, first_name, last_name, email, phone, status, created_at FROM users ORDER BY id DESC LIMIT 50');
        $this->render('admin/bulk', ['title' => 'Bulk data', 'active' => 'admin/bulk', 'rows' => $rows], 'dashboard');
    }

    public function bulkImport(): void
    {
        $this->csrfOrFail();
        if (empty($_FILES['csv']['tmp_name']) || ($_FILES['csv']['error'] ?? 1) !== 0) {
            flash('error', 'Please choose a CSV file.');
            $this->go('admin/bulk');
        }
        $handle = fopen($_FILES['csv']['tmp_name'], 'r');
        $headers = fgetcsv($handle);
        if (!$headers) { flash('error', 'CSV has no header row.'); $this->go('admin/bulk'); }
        $headers = array_map(fn ($h) => strtolower(trim($h)), $headers);
        $created = 0; $skipped = 0;
        $roles = ['student' => 4, 'instructor' => 3, 'admin' => 2, 'parent' => 5];
        while (($line = fgetcsv($handle)) !== false) {
            $data = array_combine($headers, $line) ?: [];
            $email = strtolower(trim((string) ($data['email'] ?? '')));
            if (!filter_var($email, FILTER_VALIDATE_EMAIL) || DB::scalar('SELECT COUNT(*) FROM users WHERE email=?', [$email])) {
                $skipped++; continue;
            }
            $role = $roles[strtolower(trim((string) ($data['role'] ?? 'student')))] ?? 4;
            try {
                $id = (int) DB::insert(
                    'INSERT INTO users (role_id,first_name,last_name,email,phone,password_hash,status,email_verified_at,created_at,updated_at)
                     VALUES (?,?,?,?,?,?,"active",NOW(),NOW(),NOW())',
                    [$role, trim((string) ($data['first_name'] ?? 'New')), trim((string) ($data['last_name'] ?? 'User')),
                     $email, trim((string) ($data['phone'] ?? '')), password_hash('ChangeMe123', PASSWORD_BCRYPT)]
                );
                if ($role === 4) {
                    DB::query('INSERT INTO student_profiles (user_id,student_id,created_at,updated_at) VALUES (?,?,NOW(),NOW())', [$id, 'YCBN-ST-' . date('Y') . '-' . str_pad((string) $id, 5, '0', STR_PAD_LEFT)]);
                } elseif ($role === 3) {
                    DB::query('INSERT INTO instructor_profiles (user_id,employee_id,created_at,updated_at) VALUES (?,?,NOW(),NOW())', [$id, 'YCBN-EMP-' . str_pad((string) $id, 4, '0', STR_PAD_LEFT)]);
                }
                $created++;
            } catch (\Throwable) { $skipped++; }
        }
        fclose($handle);
        log_activity('import', 'users', "CSV import: $created created, $skipped skipped");
        flash('success', "Imported $created users; skipped $skipped rows.");
        $this->go('admin/bulk');
    }

    public function bulkExport(): void
    {
        header('Content-Type: text/csv; charset=utf-8');
        header('Content-Disposition: attachment; filename="users-export-' . date('Ymd') . '.csv"');
        $out = fopen('php://output', 'w');
        fputcsv($out, ['id', 'first_name', 'last_name', 'email', 'phone', 'role', 'status', 'created_at']);
        foreach (DB::all('SELECT u.*, r.slug AS role FROM users u LEFT JOIN roles r ON r.id=u.role_id ORDER BY u.id') as $row) {
            fputcsv($out, [$row['id'], $row['first_name'], $row['last_name'], $row['email'], $row['phone'], $row['role'], $row['status'], $row['created_at']]);
        }
        fclose($out);
        exit;
    }
}
