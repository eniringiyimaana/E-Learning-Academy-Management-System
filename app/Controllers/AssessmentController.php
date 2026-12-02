<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;
use App\Services\Pdf;

final class AssessmentController extends Controller
{
    /* ---------------- Question bank ---------------- */

    public function questionBank(): void
    {
        $sql = 'SELECT qb.*, c.title AS course_title, CONCAT(u.first_name," ",u.last_name) AS author
                FROM question_bank qb LEFT JOIN courses c ON c.id=qb.course_id LEFT JOIN users u ON u.id=qb.instructor_id';
        $params = [];
        if (!role_is('admin', 'super_admin')) {
            $sql .= ' WHERE qb.instructor_id=?';
            $params[] = auth()->id();
        }
        $sql .= ' ORDER BY qb.id DESC';
        [$sql, $params] = TableQuery::where($sql, $params, ['qb.question', 'c.title']);
        $pagination = TableQuery::paginate($sql, $params);
        $courses = DB::all('SELECT id, title FROM courses WHERE instructor_id=? OR ? ORDER BY title', [auth()->id(), role_is('admin', 'super_admin') ? 1 : 0]);
        $this->render('instructor/question-bank', [
            'title' => 'Question bank', 'active' => 'instructor/question-bank',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Question or course…']],
        ], 'dashboard');
    }

    public function questionBankSave(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $question = trim((string) ($_POST['question'] ?? ''));
        if ($question === '') { flash('error', 'Question text is required.'); $this->go('instructor/question-bank'); }
        $options = [];
        foreach (preg_split('/\r?\n/', (string) ($_POST['options'] ?? '')) ?: [] as $line) {
            $line = trim($line);
            if ($line === '') { continue; }
            $options[] = ['text' => ltrim($line, '* '), 'correct' => str_starts_with($line, '*') ? 1 : 0];
        }
        $answer = trim((string) ($_POST['answer'] ?? ''));
        $fields = [
            'course_id' => $this->int('course_id') ?: null,
            'instructor_id' => auth()->id(),
            'type' => in_array($_POST['type'] ?? '', ['multiple_choice', 'true_false', 'short_answer', 'essay', 'matching'], true) ? $_POST['type'] : 'multiple_choice',
            'question' => $question,
            'options_json' => json_encode($options),
            'answer_json' => json_encode(['answer' => $answer]),
            'points' => max(0, (float) ($_POST['points'] ?? 1)),
            'explanation' => trim((string) ($_POST['explanation'] ?? '')),
            'status' => in_array($_POST['status'] ?? '', ['draft', 'published'], true) ? $_POST['status'] : 'published',
        ];
        if ($id) {
            $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
            DB::query("UPDATE question_bank SET $sets, updated_at=NOW() WHERE id=?", array_merge(array_values($fields), [$id]));
        } else {
            $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
            $marks = implode(',', array_fill(0, count($fields), '?'));
            DB::query("INSERT INTO question_bank ($cols,created_at,updated_at) VALUES ($marks,NOW(),NOW())", array_values($fields));
        }
        flash('success', 'Question bank item saved.');
        $this->go('instructor/question-bank');
    }

    /* ---------------- Grading rubrics ---------------- */

    public function rubrics(): void
    {
        $sql = 'SELECT r.*, c.title AS course_title FROM grading_rubrics r JOIN courses c ON c.id=r.course_id';
        $params = [];
        if (!role_is('admin', 'super_admin')) {
            $sql .= ' WHERE r.course_id IN (SELECT id FROM courses WHERE instructor_id=?)';
            $params[] = auth()->id();
        }
        $sql .= ' ORDER BY r.id DESC';
        $pagination = TableQuery::paginate($sql, $params);
        $courses = DB::all('SELECT id, title FROM courses WHERE instructor_id=? OR ? ORDER BY title', [auth()->id(), role_is('admin', 'super_admin') ? 1 : 0]);
        $this->render('instructor/rubrics', [
            'title' => 'Grading rubrics', 'active' => 'instructor/rubrics',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
        ], 'dashboard');
    }

    public function rubricSave(): void
    {
        $this->csrfOrFail();
        $criteria = [];
        foreach (preg_split('/\r?\n/', (string) ($_POST['criteria'] ?? '')) ?: [] as $line) {
            $line = trim($line);
            if ($line === '') { continue; }
            [$label, $points] = array_pad(explode('|', $line, 2), 2, '10');
            $criteria[] = ['label' => trim($label), 'points' => (float) trim($points)];
        }
        if (!$criteria) { flash('error', 'Add at least one criterion as "Name|points".'); $this->go('instructor/rubrics'); }
        $id = $this->int('id');
        $fields = [
            'course_id' => $this->int('course_id'),
            'title' => trim((string) ($_POST['title'] ?? 'Rubric')),
            'criteria_json' => json_encode($criteria),
            'total_points' => array_sum(array_column($criteria, 'points')),
            'status' => 'published',
        ];
        if ($id) {
            $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
            DB::query("UPDATE grading_rubrics SET $sets, updated_at=NOW() WHERE id=?", array_merge(array_values($fields), [$id]));
        } else {
            $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
            $marks = implode(',', array_fill(0, count($fields), '?'));
            DB::query("INSERT INTO grading_rubrics ($cols,created_at,updated_at) VALUES ($marks,NOW(),NOW())", array_values($fields));
        }
        flash('success', 'Rubric saved.');
        $this->go('instructor/rubrics');
    }

    /* ---------------- Gradebook and transcript ---------------- */

    public static function enrollmentScore(int $enrollmentId, ?int $studentId = null): array
    {
        $studentId ??= (int) DB::scalar('SELECT student_id FROM enrollments WHERE id=?', [$enrollmentId]);
        $items = [];
        foreach (DB::all('SELECT title,score,max_score,weight,published FROM gradebook_entries WHERE enrollment_id=? AND published=1', [$enrollmentId]) as $row) {
            $items[] = $row;
        }
        foreach (DB::all(
            'SELECT ex.title, ea.score, ea.max_score, 100 AS weight FROM exam_attempts ea
             JOIN examinations ex ON ex.id=ea.exam_id WHERE ea.enrollment_id=? AND ea.status IN ("graded","submitted") AND ea.score IS NOT NULL',
            [$enrollmentId]
        ) as $row) { $items[] = $row; }
        foreach (DB::all(
            'SELECT a.title, s.score, a.max_score, 100 AS weight FROM assignment_submissions s
             JOIN assignments a ON a.id=s.assignment_id WHERE s.enrollment_id=? AND s.status="graded" AND s.score IS NOT NULL',
            [$enrollmentId]
        ) as $row) { $items[] = $row; }
        foreach (DB::all(
            'SELECT q.title, qa.score, qa.max_score, 100 AS weight FROM quiz_attempts qa
             JOIN quizzes q ON q.id=qa.quiz_id
             WHERE qa.student_id=? AND qa.status="graded" AND qa.score IS NOT NULL
               AND q.course_id=(SELECT course_id FROM enrollments WHERE id=?)',
            [$studentId, $enrollmentId]
        ) as $row) { $items[] = $row; }

        $weighted = 0.0; $totalWeight = 0.0;
        foreach ($items as $item) {
            $max = (float) ($item['max_score'] ?? 0);
            if ($max <= 0) { continue; }
            $weight = (float) ($item['weight'] ?: 100);
            $weighted += min(100, (float) $item['score'] / $max * 100) * $weight;
            $totalWeight += $weight;
        }
        $percent = $totalWeight > 0 ? round($weighted / $totalWeight, 2) : 0.0;
        return ['items' => $items, 'percent' => $percent, 'letter' => grade_letter($percent, 100)];
    }

    private function gradebookRows(): array
    {
        $role = auth()->role();
        $sql = 'SELECT e.*, c.title AS course_title, CONCAT(u.first_name," ",u.last_name) AS student_name
                FROM enrollments e JOIN courses c ON c.id=e.course_id JOIN users u ON u.id=e.student_id';
        $params = [];
        if ($role === 'student') {
            $sql .= ' WHERE e.student_id=?';
            $params[] = auth()->id();
        } elseif ($role === 'instructor') {
            $sql .= ' WHERE c.instructor_id=?';
            $params[] = auth()->id();
        }
        $sql .= ' ORDER BY e.id DESC';
        [$sql, $params] = TableQuery::where($sql, $params, ['u.first_name', 'u.last_name', 'c.title']);
        return TableQuery::paginate($sql, $params);
    }

    public function gradebook(): void
    {
        $page = $this->gradebookRows();
        foreach ($page['rows'] as &$row) {
            $score = self::enrollmentScore((int) $row['id']);
            $row['score_percent'] = $score['percent'];
            $row['letter'] = $score['letter'];
            $row['items'] = $score['items'];
        }
        unset($row);
        $enrollments = DB::all('SELECT e.id, c.title AS course_title, CONCAT(u.first_name," ",u.last_name) AS student_name FROM enrollments e JOIN courses c ON c.id=e.course_id JOIN users u ON u.id=e.student_id ORDER BY e.id DESC LIMIT 200');
        $this->render('shared/gradebook', [
            'title' => 'Gradebook', 'active' => 'student/gradebook',
            'rows' => $page['rows'], 'pagination' => $page, 'enrollments' => $enrollments,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Student or course…']],
        ], 'dashboard');
    }

    public function gradebookSave(): void
    {
        $this->csrfOrFail();
        $enrollmentId = $this->int('enrollment_id');
        $title = trim((string) ($_POST['title'] ?? ''));
        if ($enrollmentId <= 0 || $title === '') { flash('error', 'Enrollment and title are required.'); $this->go('instructor/gradebook'); }
        DB::query(
            'INSERT INTO gradebook_entries (enrollment_id,title,category,score,max_score,weight,letter_grade,graded_by,created_at,updated_at)
             VALUES (?,?,?,?,?,?,?,?,NOW(),NOW())',
            [$enrollmentId, $title, $_POST['category'] ?? 'manual', (float) ($_POST['score'] ?? 0),
             max(1, (float) ($_POST['max_score'] ?? 100)), max(1, min(100, $this->int('weight', 100))),
             grade_letter((float) ($_POST['score'] ?? 0), max(1, (float) ($_POST['max_score'] ?? 100))), auth()->id()]
        );
        flash('success', 'Grade recorded.');
        $this->go('instructor/gradebook');
    }

    public function transcript(): void
    {
        $rows = DB::all(
            'SELECT e.*, c.title AS course_title, c.code AS course_code, cert.certificate_number,
                    cert.status AS certificate_status, cert.expires_at
             FROM enrollments e JOIN courses c ON c.id=e.course_id
             LEFT JOIN certificates cert ON cert.enrollment_id=e.id
             WHERE e.student_id=? ORDER BY e.id DESC',
            [auth()->id()]
        );
        foreach ($rows as &$row) {
            $score = self::enrollmentScore((int) $row['id']);
            $row['score_percent'] = $score['percent'];
            $row['letter'] = $score['letter'];
        }
        unset($row);
        $this->render('student/transcript', [
            'title' => 'Academic transcript', 'active' => 'student/gradebook', 'rows' => $rows, 'student' => user(),
        ], 'dashboard');
    }

    public function transcriptPdf(): void
    {
        $rows = DB::all(
            'SELECT e.*, c.title AS course_title, c.code AS course_code, cert.certificate_number
             FROM enrollments e JOIN courses c ON c.id=e.course_id
             LEFT JOIN certificates cert ON cert.enrollment_id=e.id
             WHERE e.student_id=? ORDER BY e.id DESC',
            [auth()->id()]
        );
        $pdf = new Pdf();
        $pdf->setTitle('Academic transcript');
        $pdf->text(40, 800, config('app.name'), 16, [15, 118, 110], 'F2');
        $pdf->text(40, 782, 'Academic transcript', 12, [30, 41, 59], 'F2');
        $pdf->text(40, 766, user()['first_name'] . ' ' . user()['last_name'] . '  |  ' . user()['email'], 10);
        $pdf->line(40, 756, 555, 756);
        $y = 735;
        $pdf->text(40, $y, 'Course', 10, [71, 85, 105], 'F2');
        $pdf->text(330, $y, 'Progress', 10, [71, 85, 105], 'F2');
        $pdf->text(420, $y, 'Score', 10, [71, 85, 105], 'F2');
        $pdf->text(490, $y, 'Grade', 10, [71, 85, 105], 'F2');
        $y -= 18;
        foreach ($rows as $row) {
            $score = self::enrollmentScore((int) $row['id']);
            $pdf->text(40, $y, mb_substr($row['course_code'] . ' - ' . $row['course_title'], 0, 48), 9);
            $pdf->text(330, $y, (int) $row['progress_percent'] . '%', 9);
            $pdf->text(420, $y, (string) $score['percent'] . '%', 9);
            $pdf->text(490, $y, $score['letter'], 9, [15, 118, 110], 'F2');
            $y -= 16;
            if ($y < 80) { $pdf->addPage(); $y = 780; }
        }
        $pdf->text(40, 50, 'Generated ' . date('d M Y') . '. This transcript is issued electronically by ' . config('app.name') . '.', 8, [100, 116, 139]);
        log_activity('export', 'transcripts', 'Transcript downloaded');
        $pdf->download('academic-transcript.pdf');
    }

    /* ---------------- Proctoring and attendance ---------------- */

    public function proctoring(): void
    {
        $sql = 'SELECT pe.*, ea.exam_id, ex.title AS exam_title, CONCAT(u.first_name," ",u.last_name) AS student_name
                FROM proctoring_events pe JOIN exam_attempts ea ON ea.id=pe.exam_attempt_id
                JOIN examinations ex ON ex.id=ea.exam_id JOIN users u ON u.id=ea.student_id';
        $params = [];
        if (!role_is('admin', 'super_admin')) {
            $sql .= ' WHERE ex.instructor_id=?';
            $params[] = auth()->id();
        }
        $sql .= ' ORDER BY pe.id DESC';
        [$sql, $params] = TableQuery::where($sql, $params, ['ex.title', 'u.first_name', 'u.last_name', 'pe.event_type']);
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('shared/proctoring', [
            'title' => 'Exam integrity', 'active' => 'instructor/proctoring',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Student, exam or event…']],
        ], 'dashboard');
    }

    public function proctorEvent(): void
    {
        $this->csrfOrFail();
        $attemptId = $this->int('attempt_id');
        $attempt = DB::one('SELECT * FROM exam_attempts WHERE id=? AND student_id=?', [$attemptId, auth()->id()]);
        if (!$attempt || $attempt['status'] !== 'in_progress') { $this->json(['ok' => false]); }
        $type = (string) ($_POST['event_type'] ?? 'tab_blur');
        if (!in_array($type, ['tab_blur', 'tab_focus', 'fullscreen_exit', 'paste', 'copy', 'disconnect'], true)) { $type = 'tab_blur'; }
        DB::query(
            'INSERT INTO proctoring_events (exam_attempt_id,event_type,detail,created_at) VALUES (?,?,?,NOW())',
            [$attemptId, $type, mb_substr((string) ($_POST['detail'] ?? ''), 0, 240)]
        );
        $this->json(['ok' => true]);
    }

    public function attendance(): void
    {
        $sql = 'SELECT cs.*, c.title AS course_title, CONCAT(u.first_name," ",u.last_name) AS instructor_name,
                       (SELECT COUNT(*) FROM classroom_participants cp WHERE cp.session_id=cs.id AND cp.role="student") AS students,
                       (SELECT COUNT(*) FROM classroom_participants cp WHERE cp.session_id=cs.id) AS total
                FROM classroom_sessions cs JOIN courses c ON c.id=cs.course_id
                JOIN users u ON u.id=cs.instructor_id';
        $params = [];
        if (!role_is('admin', 'super_admin')) {
            $sql .= ' WHERE cs.instructor_id=?';
            $params[] = auth()->id();
        }
        $sql .= ' ORDER BY cs.scheduled_at DESC';
        [$sql, $params] = TableQuery::where($sql, $params, ['cs.title', 'c.title']);
        $pagination = TableQuery::paginate($sql, $params);
        foreach ($pagination['rows'] as &$row) {
            $row['participants'] = DB::all(
                'SELECT cp.*, CONCAT(u.first_name," ",u.last_name) AS name,
                        TIMESTAMPDIFF(MINUTE, cp.created_at, COALESCE(cp.left_at, cp.last_seen_at)) AS minutes
                 FROM classroom_participants cp JOIN users u ON u.id=cp.user_id
                 WHERE cp.session_id=? ORDER BY cp.role, u.first_name',
                [$row['id']]
            );
        }
        unset($row);
        $this->render('shared/attendance', [
            'title' => 'Class attendance', 'active' => 'instructor/attendance',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Session or course…']],
        ], 'dashboard');
    }
}
