<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;

final class AcademicController extends Controller
{
    /** Course titles the student must complete before enrolling in $courseId. */
    public static function prerequisitesMissing(int $studentId, int $courseId): array
    {
        $rows = DB::all(
            'SELECT pr.prerequisite_course_id, c.title FROM course_prerequisites pr JOIN courses c ON c.id=pr.prerequisite_course_id WHERE pr.course_id=?',
            [$courseId]
        );
        $missing = [];
        foreach ($rows as $row) {
            $done = DB::scalar(
                'SELECT COUNT(*) FROM enrollments WHERE student_id=? AND course_id=? AND status="completed"',
                [$studentId, $row['prerequisite_course_id']]
            );
            if (!$done) { $missing[] = $row['title']; }
        }
        return $missing;
    }

    public static function chooseCohort(int $courseId): ?int
    {
        $id = DB::scalar(
            'SELECT c.id FROM cohorts c JOIN intakes i ON i.id=c.intake_id
             WHERE c.course_id=? AND c.status="open" AND i.status="open"
             ORDER BY i.start_date DESC LIMIT 1',
            [$courseId]
        );
        return $id ? (int) $id : null;
    }

    /* ---------------- Intakes ---------------- */

    public function intakes(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT i.*, (SELECT COUNT(*) FROM cohorts c WHERE c.intake_id=i.id) AS cohorts FROM intakes i ORDER BY i.start_date DESC',
            [],
            ['i.code', 'i.name']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/intakes', [
            'title' => 'Intakes', 'active' => 'admin/intakes',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Code or name…']],
        ], 'dashboard');
    }

    public function intakeSave(): void
    {
        $this->csrfOrFail();
        $code = strtoupper(trim((string) ($_POST['code'] ?? '')));
        $name = trim((string) ($_POST['name'] ?? ''));
        if ($code === '' || $name === '') { flash('error', 'Code and name are required.'); $this->go('admin/intakes'); }
        $id = $this->int('id');
        $fields = [
            'code' => $code, 'name' => $name,
            'start_date' => (string) ($_POST['start_date'] ?? date('Y-m-d')),
            'end_date' => !empty($_POST['end_date']) ? (string) $_POST['end_date'] : null,
            'status' => in_array($_POST['status'] ?? '', ['planned', 'open', 'closed'], true) ? $_POST['status'] : 'planned',
        ];
        if ($id) {
            $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
            DB::query("UPDATE intakes SET $sets, updated_at=NOW() WHERE id=?", array_merge(array_values($fields), [$id]));
        } else {
            $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
            $marks = implode(',', array_fill(0, count($fields), '?'));
            DB::query("INSERT INTO intakes ($cols,created_at,updated_at) VALUES ($marks,NOW(),NOW())", array_values($fields));
        }
        flash('success', 'Intake saved.');
        $this->go('admin/intakes');
    }

    /* ---------------- Cohorts ---------------- */

    public function cohorts(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT co.*, i.name AS intake_name, c.title AS course_title,
                    (SELECT COUNT(*) FROM enrollments e WHERE e.cohort_id=co.id) AS students
             FROM cohorts co JOIN intakes i ON i.id=co.intake_id JOIN courses c ON c.id=co.course_id ORDER BY co.id DESC',
            [],
            ['co.name', 'i.name', 'c.title']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $intakes = DB::all('SELECT id, name FROM intakes ORDER BY start_date DESC');
        $courses = DB::all('SELECT id, title FROM courses ORDER BY title');
        $this->render('admin/cohorts', [
            'title' => 'Cohorts', 'active' => 'admin/cohorts',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'intakes' => $intakes, 'courses' => $courses,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Cohort, intake or course…']],
        ], 'dashboard');
    }

    public function cohortSave(): void
    {
        $this->csrfOrFail();
        $name = trim((string) ($_POST['name'] ?? ''));
        if ($name === '') { flash('error', 'Cohort name is required.'); $this->go('admin/cohorts'); }
        $id = $this->int('id');
        $fields = [
            'intake_id' => $this->int('intake_id'),
            'course_id' => $this->int('course_id'),
            'name' => $name,
            'capacity' => $this->int('capacity') ?: null,
            'status' => in_array($_POST['status'] ?? '', ['planned', 'open', 'closed'], true) ? $_POST['status'] : 'open',
        ];
        if ($id) {
            $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
            DB::query("UPDATE cohorts SET $sets, updated_at=NOW() WHERE id=?", array_merge(array_values($fields), [$id]));
        } else {
            $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
            $marks = implode(',', array_fill(0, count($fields), '?'));
            DB::query("INSERT INTO cohorts ($cols,created_at,updated_at) VALUES ($marks,NOW(),NOW())", array_values($fields));
        }
        flash('success', 'Cohort saved.');
        $this->go('admin/cohorts');
    }

    /* ---------------- Prerequisites ---------------- */

    public function prerequisites(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT pr.*, c.title AS course_title, p.title AS required_title
             FROM course_prerequisites pr JOIN courses c ON c.id=pr.course_id
             JOIN courses p ON p.id=pr.prerequisite_course_id ORDER BY pr.id DESC',
            [],
            ['c.title', 'p.title']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = DB::all('SELECT id, title FROM courses ORDER BY title');
        $this->render('admin/prerequisites', [
            'title' => 'Course prerequisites', 'active' => 'admin/prerequisites',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Course…']],
        ], 'dashboard');
    }

    public function prerequisiteSave(): void
    {
        $this->csrfOrFail();
        $courseId = $this->int('course_id');
        $requiredId = $this->int('prerequisite_course_id');
        if ($courseId <= 0 || $requiredId <= 0 || $courseId === $requiredId) {
            flash('error', 'Choose two different courses.');
            $this->go('admin/prerequisites');
        }
        DB::query(
            'INSERT INTO course_prerequisites (course_id,prerequisite_course_id,minimum_score,created_at)
             VALUES (?,?,?,NOW()) ON DUPLICATE KEY UPDATE minimum_score=VALUES(minimum_score)',
            [$courseId, $requiredId, (float) ($_POST['minimum_score'] ?? 50)]
        );
        flash('success', 'Prerequisite saved.');
        $this->go('admin/prerequisites');
    }

    public function prerequisiteDelete(): void
    {
        $this->csrfOrFail();
        DB::query('DELETE FROM course_prerequisites WHERE id=?', [$this->int('id')]);
        flash('success', 'Prerequisite removed.');
        $this->go('admin/prerequisites');
    }

    /* ---------------- Calendar ---------------- */

    public function calendar(): void
    {
        $month = max(1, min(12, $this->int('month', (int) date('n'))));
        $year = $this->int('year', (int) date('Y'));
        $rows = DB::all(
            'SELECT ce.*, c.title AS course_title, CONCAT(u.first_name," ",u.last_name) AS instructor_name
             FROM calendar_events ce LEFT JOIN courses c ON c.id=ce.course_id
             LEFT JOIN users u ON u.id=ce.instructor_id
             WHERE ce.status="published" AND MONTH(ce.starts_at)=? AND YEAR(ce.starts_at)=?
             ORDER BY ce.starts_at',
            [$month, $year]
        );
        $courses = DB::all('SELECT id, title FROM courses ORDER BY title');
        $this->render('shared/calendar', [
            'title' => 'Calendar', 'active' => 'calendar',
            'rows' => $rows, 'month' => $month, 'year' => $year, 'courses' => $courses,
        ], 'dashboard');
    }

    public function calendarSave(): void
    {
        $this->csrfOrFail();
        $title = trim((string) ($_POST['title'] ?? ''));
        $starts = (string) ($_POST['starts_at'] ?? '');
        if ($title === '' || $starts === '') { flash('error', 'Title and start date are required.'); $this->go('calendar'); }
        $id = $this->int('id');
        $fields = [
            'title' => $title,
            'description' => trim((string) ($_POST['description'] ?? '')),
            'event_type' => in_array($_POST['event_type'] ?? '', ['class', 'exam', 'assignment', 'holiday', 'general'], true) ? $_POST['event_type'] : 'general',
            'starts_at' => date('Y-m-d H:i:s', strtotime($starts)),
            'ends_at' => !empty($_POST['ends_at']) ? date('Y-m-d H:i:s', strtotime($_POST['ends_at'])) : null,
            'course_id' => $this->int('course_id') ?: null,
            'instructor_id' => auth()->id(),
            'location' => trim((string) ($_POST['location'] ?? '')),
            'created_by' => auth()->id(),
            'status' => 'published',
        ];
        if ($id) {
            $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
            DB::query("UPDATE calendar_events SET $sets, updated_at=NOW() WHERE id=?", array_merge(array_values($fields), [$id]));
        } else {
            $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
            $marks = implode(',', array_fill(0, count($fields), '?'));
            DB::query("INSERT INTO calendar_events ($cols,created_at,updated_at) VALUES ($marks,NOW(),NOW())", array_values($fields));
        }
        flash('success', 'Calendar event saved.');
        $this->go('calendar');
    }

    /* ---------------- Certificate renewal ---------------- */

    public function renewals(): void
    {
        $rows = DB::all(
            'SELECT cr.*, cert.certificate_number, c.title AS course_title
             FROM certificate_renewals cr JOIN certificates cert ON cert.id=cr.certificate_id
             JOIN courses c ON c.id=cert.course_id WHERE cr.student_id=? ORDER BY cr.id DESC',
            [auth()->id()]
        );
        $certificates = DB::all(
            'SELECT cert.id, cert.certificate_number, c.title AS course_title FROM certificates cert
             JOIN courses c ON c.id=cert.course_id WHERE cert.student_id=? AND cert.status="active"',
            [auth()->id()]
        );
        $this->render('student/renewals', [
            'title' => 'Certificate renewal', 'active' => 'student/renewals',
            'rows' => $rows, 'certificates' => $certificates,
        ], 'dashboard');
    }

    public function renewalRequest(): void
    {
        $this->csrfOrFail();
        $certId = $this->int('certificate_id');
        $cert = DB::one('SELECT * FROM certificates WHERE id=? AND student_id=?', [$certId, auth()->id()]);
        if (!$cert) { abort(403); }
        DB::query(
            'INSERT INTO certificate_renewals (certificate_id,student_id,reason,status,created_at) VALUES (?,?,?,"pending",NOW())',
            [$certId, auth()->id(), trim((string) ($_POST['reason'] ?? ''))]
        );
        flash('success', 'Renewal request submitted.');
        $this->go('student/renewals');
    }

    public function adminRenewals(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT cr.*, cert.certificate_number, c.title AS course_title,
                    CONCAT(u.first_name," ",u.last_name) AS student_name
             FROM certificate_renewals cr JOIN certificates cert ON cert.id=cr.certificate_id
             JOIN courses c ON c.id=cert.course_id JOIN users u ON u.id=cr.student_id ORDER BY cr.id DESC',
            [],
            ['u.first_name', 'u.last_name', 'cert.certificate_number']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/renewals', [
            'title' => 'Certificate renewals', 'active' => 'admin/renewals',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Student or certificate…']],
        ], 'dashboard');
    }

    public function renewalAction(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        $row = DB::one('SELECT * FROM certificate_renewals WHERE id=?', [$id]);
        if (!$row) { abort(404); }
        DB::query(
            'UPDATE certificate_renewals SET status=?, reviewed_by=?, review_notes=?, decided_at=NOW() WHERE id=?',
            [in_array($action, ['approved', 'rejected'], true) ? $action : 'rejected', auth()->id(), trim((string) ($_POST['notes'] ?? '')), $id]
        );
        if ($action === 'approved') {
            DB::query(
                'UPDATE certificates SET status="active", expires_at=DATE_ADD(CURDATE(), INTERVAL 1 YEAR), renewal_count=renewal_count+1 WHERE id=?',
                [$row['certificate_id']]
            );
        }
        notify_user((int) $row['student_id'], 'Certificate renewal ' . $action, 'Your renewal request was ' . $action . '.', 'certificate', 'student/certificates');
        flash('success', 'Renewal request updated.');
        $this->go('admin/renewals');
    }
}
