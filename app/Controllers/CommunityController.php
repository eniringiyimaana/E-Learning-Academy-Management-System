<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;

final class CommunityController extends Controller
{
    /* ---------------- Course reviews ---------------- */

    public function studentReviewSave(): void
    {
        $this->csrfOrFail();
        $courseId = $this->int('course_id');
        $rating = max(1, min(5, $this->int('rating', 5)));
        $title = trim((string) ($_POST['title'] ?? ''));
        $body = trim((string) ($_POST['body'] ?? ''));
        if ($courseId <= 0 || $body === '') {
            flash('error', 'Please write a review before submitting.');
            $this->go('student/course&id=' . $courseId);
        }
        DB::query(
            'INSERT INTO reviews (course_id,student_id,rating,title,body,status,created_at,updated_at)
             VALUES (?,?,?,?,?,"pending",NOW(),NOW())
             ON DUPLICATE KEY UPDATE rating=VALUES(rating), title=VALUES(title), body=VALUES(body),
               status="pending", updated_at=NOW()',
            [$courseId, auth()->id(), $rating, $title, $body]
        );
        flash('success', 'Thank you. Your review is waiting for moderation.');
        $this->go('student/course&id=' . $courseId);
    }

    public function adminReviews(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT r.*, c.title AS course_title, CONCAT(u.first_name," ",u.last_name) AS student_name
             FROM reviews r JOIN courses c ON c.id=r.course_id JOIN users u ON u.id=r.student_id ORDER BY r.id DESC',
            [],
            ['c.title', 'u.first_name', 'u.last_name', 'r.body'],
            ['status' => ['column' => 'r.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/reviews', [
            'title' => 'Course reviews', 'active' => 'admin/reviews',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Course, student or review…'],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['pending' => 'Pending', 'approved' => 'Approved', 'rejected' => 'Rejected'], 'empty' => 'All statuses'],
            ],
        ], 'dashboard');
    }

    public function reviewModerate(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        if (!in_array($action, ['approved', 'rejected'], true)) { $this->go('admin/reviews'); }
        DB::query('UPDATE reviews SET status=?, moderated_by=?, updated_at=NOW() WHERE id=?', [$action, auth()->id(), $id]);
        if ($action === 'approved') {
            DB::query(
                'UPDATE courses SET rating=(SELECT ROUND(AVG(rating),2) FROM reviews WHERE course_id=(SELECT course_id FROM reviews WHERE id=?) AND status="approved"),
                 rating_count=(SELECT COUNT(*) FROM reviews WHERE course_id=(SELECT course_id FROM reviews WHERE id=?) AND status="approved") WHERE id=(SELECT course_id FROM reviews WHERE id=?)',
                [$id, $id, $id]
            );
            $row = DB::one('SELECT r.student_id, c.title AS course_title FROM reviews r JOIN courses c ON c.id=r.course_id WHERE r.id=?', [$id]);
            if ($row) {
                notify_user((int) $row['student_id'], 'Review published', 'Your review of ' . $row['course_title'] . ' is now visible.', 'review', 'student/courses');
            }
        }
        flash('success', 'Review ' . $action . '.');
        $this->go('admin/reviews');
    }

    /* ---------------- Discussion forum ---------------- */

    public function forumIndex(): void
    {
        $rows = DB::all(
            'SELECT fc.*, (SELECT COUNT(*) FROM forum_topics ft WHERE ft.category_id=fc.id AND ft.status="open") AS topics,
                    (SELECT MAX(last_post_at) FROM forum_topics ft WHERE ft.category_id=fc.id) AS last_post
             FROM forum_categories fc WHERE fc.status="open" ORDER BY fc.id'
        );
        $this->render('shared/forum', [
            'title' => 'Community forum', 'active' => 'forum', 'categories' => $rows,
        ], 'dashboard');
    }

    public function forumCategory(): void
    {
        $id = $this->int('id');
        $category = DB::one('SELECT * FROM forum_categories WHERE id=? AND status="open"', [$id]);
        if (!$category) { abort(404, 'Category not found.'); }
        $rows = DB::all(
            'SELECT ft.*, CONCAT(u.first_name," ",u.last_name) AS author,
                    (SELECT COUNT(*) FROM forum_posts fp WHERE fp.topic_id=ft.id AND fp.status="visible") AS replies
             FROM forum_topics ft JOIN users u ON u.id=ft.user_id
             WHERE ft.category_id=? AND ft.status="open" ORDER BY ft.is_pinned DESC, ft.last_post_at DESC',
            [$id]
        );
        $this->render('shared/forum-category', [
            'title' => $category['name'], 'active' => 'forum', 'category' => $category, 'topics' => $rows,
        ], 'dashboard');
    }

    public function forumTopic(): void
    {
        $id = $this->int('id');
        $topic = DB::one(
            'SELECT ft.*, fc.name AS category_name, CONCAT(u.first_name," ",u.last_name) AS author
             FROM forum_topics ft JOIN forum_categories fc ON fc.id=ft.category_id
             JOIN users u ON u.id=ft.user_id WHERE ft.id=?',
            [$id]
        );
        if (!$topic || $topic['status'] === 'hidden') { abort(404, 'Topic not found.'); }
        if (is_post()) {
            $this->csrfOrFail();
            $body = trim((string) ($_POST['body'] ?? ''));
            if ($body !== '' && $topic['is_locked'] == 0) {
                DB::query('INSERT INTO forum_posts (topic_id,user_id,body,created_at) VALUES (?,?,?,NOW())', [$id, auth()->id(), $body]);
                DB::query('UPDATE forum_topics SET last_post_at=NOW(), updated_at=NOW() WHERE id=?', [$id]);
                flash('success', 'Reply posted.');
                $this->go('forum/topic&id=' . $id);
            }
            flash('error', 'Please write a reply.');
        }
        $posts = DB::all(
            'SELECT fp.*, CONCAT(u.first_name," ",u.last_name) AS author, r.slug AS role
             FROM forum_posts fp JOIN users u ON u.id=fp.user_id LEFT JOIN roles r ON r.id=u.role_id
             WHERE fp.topic_id=? AND fp.status="visible" ORDER BY fp.id',
            [$id]
        );
        $this->render('shared/forum-topic', [
            'title' => $topic['title'], 'active' => 'forum', 'topic' => $topic, 'posts' => $posts,
        ], 'dashboard');
    }

    public function forumTopicSave(): void
    {
        $this->csrfOrFail();
        $categoryId = $this->int('category_id');
        $title = trim((string) ($_POST['title'] ?? ''));
        $body = trim((string) ($_POST['body'] ?? ''));
        if ($categoryId <= 0 || $title === '' || $body === '') {
            flash('error', 'Category, title and message are required.');
            $this->go('forum');
        }
        $id = (int) DB::insert(
            'INSERT INTO forum_topics (category_id,user_id,title,body,last_post_at,created_at,updated_at)
             VALUES (?,?,?,?,NOW(),NOW(),NOW())',
            [$categoryId, auth()->id(), $title, $body]
        );
        flash('success', 'Topic created.');
        $this->go('forum/topic&id=' . $id);
    }

    public function adminForum(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT ft.*, fc.name AS category_name, CONCAT(u.first_name," ",u.last_name) AS author
             FROM forum_topics ft JOIN forum_categories fc ON fc.id=ft.category_id
             JOIN users u ON u.id=ft.user_id ORDER BY ft.id DESC',
            [],
            ['ft.title', 'fc.name', 'u.first_name', 'u.last_name']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/forum', [
            'title' => 'Forum moderation', 'active' => 'admin/forum',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Topic, author or category…']],
        ], 'dashboard');
    }

    public function forumModerate(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        if ($action === 'pin') { DB::query('UPDATE forum_topics SET is_pinned=1-is_pinned WHERE id=?', [$id]); }
        elseif ($action === 'lock') { DB::query('UPDATE forum_topics SET is_locked=1-is_locked WHERE id=?', [$id]); }
        elseif ($action === 'hide') { DB::query('UPDATE forum_topics SET status=IF(status="hidden","open","hidden") WHERE id=?', [$id]); }
        flash('success', 'Forum topic updated.');
        $this->go('admin/forum');
    }

    /* ---------------- Alumni ---------------- */

    public function alumniProfile(): void
    {
        $profile = DB::one('SELECT * FROM alumni_profiles WHERE user_id=?', [auth()->id()]);
        if (is_post()) {
            $this->csrfOrFail();
            $fields = [
                'user_id' => auth()->id(),
                'graduation_year' => $this->int('graduation_year') ?: null,
                'employment_status' => in_array($_POST['employment_status'] ?? '', ['employed', 'self_employed', 'studying', 'unemployed'], true) ? $_POST['employment_status'] : null,
                'employer' => trim((string) ($_POST['employer'] ?? '')),
                'job_title' => trim((string) ($_POST['job_title'] ?? '')),
                'linkedin' => trim((string) ($_POST['linkedin'] ?? '')),
                'bio' => trim((string) ($_POST['body'] ?? $_POST['bio'] ?? '')),
                'is_public' => !empty($_POST['is_public']) ? 1 : 0,
                'status' => 'pending',
            ];
            if ($profile) {
                $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
                DB::query("UPDATE alumni_profiles SET $sets, updated_at=NOW() WHERE user_id=?", array_merge(array_values($fields), [auth()->id()]));
            } else {
                $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
                $marks = implode(',', array_fill(0, count($fields), '?'));
                DB::query("INSERT INTO alumni_profiles ($cols,created_at,updated_at) VALUES ($marks,NOW(),NOW())", array_values($fields));
            }
            flash('success', 'Alumni profile saved and submitted for approval.');
            $this->go('student/alumni');
        }
        $this->render('student/alumni', [
            'title' => 'Alumni profile', 'active' => 'student/alumni', 'profile' => $profile,
        ], 'dashboard');
    }

    public function alumniDirectory(): void
    {
        $rows = DB::all(
            'SELECT ap.*, CONCAT(u.first_name," ",u.last_name) AS name
             FROM alumni_profiles ap JOIN users u ON u.id=ap.user_id
             WHERE ap.status="approved" AND ap.is_public=1 ORDER BY ap.graduation_year DESC, u.first_name'
        );
        $this->render('public/alumni', ['title' => 'Alumni network', 'active' => 'alumni', 'rows' => $rows], 'public');
    }

    public function adminAlumni(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT ap.*, CONCAT(u.first_name," ",u.last_name) AS name, u.email
             FROM alumni_profiles ap JOIN users u ON u.id=ap.user_id ORDER BY ap.id DESC',
            [],
            ['u.first_name', 'u.last_name', 'ap.employer']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/alumni', [
            'title' => 'Alumni', 'active' => 'admin/alumni',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Name or employer…']],
        ], 'dashboard');
    }

    public function alumniAction(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        DB::query('UPDATE alumni_profiles SET status=? WHERE id=?', [in_array($action, ['approved', 'hidden'], true) ? $action : 'pending', $id]);
        flash('success', 'Alumni profile updated.');
        $this->go('admin/alumni');
    }

    /* ---------------- Consent and data requests ---------------- */

    public function consents(): void
    {
        if (is_post()) {
            $this->csrfOrFail();
            foreach (['terms', 'privacy', 'marketing'] as $kind) {
                DB::query(
                    'INSERT INTO consents (user_id,kind,accepted,accepted_at,ip_address,created_at)
                     VALUES (?,?,?,NOW(),?,NOW())
                     ON DUPLICATE KEY UPDATE accepted=VALUES(accepted), accepted_at=VALUES(accepted_at), ip_address=VALUES(ip_address)',
                    [auth()->id(), $kind, !empty($_POST[$kind]) ? 1 : 0, $_SERVER['REMOTE_ADDR'] ?? null]
                );
            }
            flash('success', 'Your preferences were saved.');
            $this->go('student/consents');
        }
        $rows = DB::all('SELECT * FROM consents WHERE user_id=?', [auth()->id()]);
        $requests = DB::all('SELECT * FROM gdpr_requests WHERE user_id=? ORDER BY id DESC', [auth()->id()]);
        $this->render('student/consents', [
            'title' => 'Privacy & consent', 'active' => 'student/consents',
            'consents' => array_column($rows, 'accepted', 'kind'), 'requests' => $requests,
        ], 'dashboard');
    }

    public function dataRequest(): void
    {
        $this->csrfOrFail();
        $type = (string) ($_POST['type'] ?? 'export');
        if (!in_array($type, ['export', 'delete'], true)) { $type = 'export'; }
        DB::query('INSERT INTO gdpr_requests (user_id,type,status,created_at) VALUES (?,?,"pending",NOW())', [auth()->id(), $type]);
        flash('success', 'Request received. The registry team will process it shortly.');
        $this->go('student/consents');
    }

    public function gdprDownload(): void
    {
        $id = $this->int('id');
        $row = DB::one('SELECT * FROM gdpr_requests WHERE id=?', [$id]);
        if (!$row || empty($row['file_path'])) { abort(404); }
        $path = ROOT . '/storage/gdpr/' . basename($row['file_path']);
        if (!is_file($path)) { abort(404, 'Export file is missing.'); }
        header('Content-Type: application/json');
        header('Content-Disposition: attachment; filename="' . basename($path) . '"');
        header('Content-Length: ' . filesize($path));
        readfile($path);
        exit;
    }

    public function adminGdpr(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT g.*, CONCAT(u.first_name," ",u.last_name) AS name, u.email
             FROM gdpr_requests g JOIN users u ON u.id=g.user_id ORDER BY g.id DESC',
            [],
            ['u.first_name', 'u.last_name', 'u.email']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/gdpr', [
            'title' => 'Data requests', 'active' => 'admin/gdpr',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Student name or email…']],
        ], 'dashboard');
    }

    public function gdprAction(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        $request = DB::one('SELECT * FROM gdpr_requests WHERE id=?', [$id]);
        if (!$request) { abort(404); }
        if ($action === 'export') {
            $data = [
                'user' => DB::one('SELECT id,first_name,last_name,email,phone,created_at FROM users WHERE id=?', [$request['user_id']]),
                'enrollments' => DB::all('SELECT * FROM enrollments WHERE student_id=?', [$request['user_id']]),
                'payments' => DB::all('SELECT id,reference_number,amount,method,status,created_at FROM payments WHERE student_id=?', [$request['user_id']]),
                'certificates' => DB::all('SELECT certificate_number,completion_date,status FROM certificates WHERE student_id=?', [$request['user_id']]),
                'consents' => DB::all('SELECT kind,accepted,accepted_at FROM consents WHERE user_id=?', [$request['user_id']]),
            ];
            $dir = ROOT . '/storage/gdpr';
            if (!is_dir($dir)) { @mkdir($dir, 0755, true); }
            $file = 'export-' . $request['id'] . '-' . date('Ymd') . '.json';
            @file_put_contents($dir . '/' . $file, json_encode($data, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE));
            DB::query('UPDATE gdpr_requests SET status="completed", file_path=?, reviewed_by=?, completed_at=NOW() WHERE id=?', [$file, auth()->id(), $id]);
            flash('success', 'Data export prepared.');
        } elseif ($action === 'delete') {
            DB::query(
                'UPDATE users SET first_name="Former", last_name="Student", email=CONCAT("deleted-",id,"@example.invalid"), phone=NULL, status="suspended" WHERE id=?',
                [$request['user_id']]
            );
            DB::query('UPDATE gdpr_requests SET status="completed", reviewed_by=?, completed_at=NOW() WHERE id=?', [auth()->id(), $id]);
            log_activity('delete', 'gdpr', 'Personal data anonymised for user #' . $request['user_id'], 'warning');
            flash('success', 'Personal data anonymised.');
        } elseif ($action === 'reject') {
            DB::query('UPDATE gdpr_requests SET status="rejected", reviewed_by=?, completed_at=NOW() WHERE id=?', [auth()->id(), $id]);
            flash('warning', 'Request rejected.');
        }
        $this->go('admin/gdpr');
    }

    /* ---------------- Parent links and portal ---------------- */

    public function adminParents(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT pl.*, CONCAT(s.first_name," ",s.last_name) AS student_name, s.email AS student_email,
                    CONCAT(p.first_name," ",p.last_name) AS parent_name, p.email AS parent_email
             FROM parent_links pl JOIN users s ON s.id=pl.student_id JOIN users p ON p.id=pl.parent_id ORDER BY pl.id DESC',
            [],
            ['s.first_name', 's.last_name', 'p.first_name', 'p.last_name']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $students = DB::all('SELECT u.id, CONCAT(u.first_name," ",u.last_name) AS name FROM users u WHERE u.role_id=4 ORDER BY name');
        $parents = DB::all('SELECT u.id, CONCAT(u.first_name," ",u.last_name) AS name FROM users u WHERE u.role_id=5 OR u.role_id=6 ORDER BY name');
        if (!$parents) { $parents = DB::all('SELECT id, CONCAT(first_name," ",last_name) AS name FROM users ORDER BY name LIMIT 100'); }
        $this->render('admin/parents', [
            'title' => 'Parent links', 'active' => 'admin/parents',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'students' => $students, 'parents' => $parents,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Student or parent…']],
        ], 'dashboard');
    }

    public function parentLinkSave(): void
    {
        $this->csrfOrFail();
        $studentId = $this->int('student_id');
        $parentId = $this->int('parent_id');
        if ($studentId <= 0 || $parentId <= 0 || $studentId === $parentId) {
            flash('error', 'Choose a student and a different parent account.');
            $this->go('admin/parents');
        }
        DB::query(
            'INSERT INTO parent_links (student_id,parent_id,relationship,status,created_by,created_at)
             VALUES (?,?,?,?,?,NOW()) ON DUPLICATE KEY UPDATE relationship=VALUES(relationship), status=VALUES(status)',
            [$studentId, $parentId, trim((string) ($_POST['relationship'] ?? 'Parent')), $_POST['status'] ?? 'active', auth()->id()]
        );
        notify_user($parentId, 'Student link created', 'You can now view academic progress for a linked student.', 'parent', 'parent/dashboard');
        flash('success', 'Parent link saved.');
        $this->go('admin/parents');
    }

    public function parentDashboard(): void
    {
        $students = DB::all(
            'SELECT pl.*, CONCAT(u.first_name," ",u.last_name) AS student_name, sp.student_id
             FROM parent_links pl JOIN users u ON u.id=pl.student_id
             LEFT JOIN student_profiles sp ON sp.user_id=u.id
             WHERE pl.parent_id=? AND pl.status="active" ORDER BY u.first_name',
            [auth()->id()]
        );
        foreach ($students as &$student) {
            $student['courses'] = DB::all(
                'SELECT e.status, e.progress_percent, c.title FROM enrollments e JOIN courses c ON c.id=e.course_id WHERE e.student_id=? ORDER BY e.id DESC LIMIT 10',
                [$student['student_id']]
            );
        }
        unset($student);
        $this->render('parent/dashboard', [
            'title' => 'Parent overview', 'active' => 'parent/dashboard', 'students' => $students,
        ], 'dashboard');
    }
}
