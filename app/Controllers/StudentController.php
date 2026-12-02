<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;
use App\Core\Upload;
use App\Services\AdmissionService;
use App\Services\CertificateService;
use App\Services\MessageAttachments;
use App\Services\MessageThreads;

final class StudentController extends Controller
{
    private function enrollmentForCourse(int $courseId): ?array
    {
        return DB::one(
            'SELECT * FROM enrollments WHERE student_id=? AND course_id=?
             AND status IN ("active","completed")
             AND payment_status IN ("verified","not_required") LIMIT 1',
            [auth()->id(), $courseId]
        );
    }

    private function pendingPaymentForCourse(int $courseId): bool
    {
        return (bool) DB::scalar(
            'SELECT COUNT(*) FROM enrollments WHERE student_id=? AND course_id=? AND payment_status="pending"',
            [auth()->id(), $courseId]
        );
    }

    private function denyCourseAccess(int $courseId, string $message): void
    {
        if ($this->pendingPaymentForCourse($courseId)) {
            flash('warning', 'Course access is locked until your payment is confirmed. Submit your payment reference and wait for verification.');
            $this->go('student/courses');
        }
        abort(403, $message);
    }

    private function ownedEnrollment(int $enrollmentId): ?array
    {
        return DB::one('SELECT * FROM enrollments WHERE id=? AND student_id=? LIMIT 1', [$enrollmentId, auth()->id()]);
    }

    private function refreshProgress(int $enrollmentId): void
    {
        $enrollment = $this->ownedEnrollment($enrollmentId);
        if (!$enrollment) { return; }
        $total = (int) DB::scalar(
            'SELECT COUNT(*) FROM lessons l JOIN course_modules m ON m.id=l.module_id
             WHERE m.course_id=? AND l.status="published"',
            [$enrollment['course_id']]
        );
        $done = (int) DB::scalar('SELECT COUNT(DISTINCT lesson_id) FROM lesson_progress WHERE enrollment_id=?', [$enrollmentId]);
        $pct = percent($done, $total);

        $completed = $enrollment['status'] === 'completed';
        // A certificate requires every published lesson plus a graded pass in a published exam.
        if (!$completed && $total > 0 && $done === $total) {
            $exams = (int) DB::scalar(
                'SELECT COUNT(*) FROM examinations WHERE course_id=? AND status="published"',
                [$enrollment['course_id']]
            );
            $passed = $exams > 0 ? (int) DB::scalar(
                'SELECT COUNT(*) FROM exam_attempts a JOIN examinations e ON e.id=a.exam_id
                 WHERE e.course_id=? AND a.student_id=? AND a.status="graded" AND a.score >= e.pass_score',
                [$enrollment['course_id'], auth()->id()]
            ) : 0;
            if ($passed > 0) {
                $completed = true;
                DB::query('UPDATE enrollments SET status="completed", progress_percent=100, completed_at=NOW() WHERE id=?', [$enrollmentId]);
                CertificateService::issue($enrollmentId, 1);
                log_activity('complete', 'courses', 'Student completed enrollment #' . $enrollmentId);
            }
        }
        DB::query('UPDATE enrollments SET progress_percent=?, updated_at=NOW() WHERE id=?', [$pct, $enrollmentId]);
    }

    public function dashboard(): void
    {
        $id = auth()->id();
        $enrollments = DB::all(
            'SELECT e.*, c.title, c.code, c.thumbnail, c.price, c.duration_hours, cat.name AS category_name,
                    (SELECT COUNT(*) FROM lessons l JOIN course_modules m ON m.id=l.module_id WHERE m.course_id=c.id AND l.status="published") AS total_lessons,
                    (SELECT COUNT(DISTINCT lp.lesson_id) FROM lesson_progress lp WHERE lp.enrollment_id=e.id) AS done_lessons
             FROM enrollments e JOIN courses c ON c.id=e.course_id
             LEFT JOIN course_categories cat ON cat.id=c.category_id
             WHERE e.student_id=? ORDER BY e.status="active" DESC, e.id DESC LIMIT 8',
            [$id]
        );
        $assignments = DB::all(
            'SELECT a.*, c.title AS course_title,
                    (SELECT status FROM assignment_submissions s WHERE s.assignment_id=a.id AND s.student_id=?) AS submission_status
             FROM assignments a JOIN enrollments e ON e.course_id=a.course_id AND e.student_id=?
                AND e.status IN ("active","completed") AND e.payment_status IN ("verified","not_required")
             JOIN courses c ON c.id=a.course_id
             WHERE a.status="published" ORDER BY a.due_date ASC LIMIT 6',
            [$id, $id]
        );
        $exams = DB::all(
            'SELECT ex.*, c.title AS course_title,
                    (SELECT COUNT(*) FROM exam_attempts ea WHERE ea.exam_id=ex.id AND ea.student_id=?) AS attempts
             FROM examinations ex JOIN enrollments e ON e.course_id=ex.course_id AND e.student_id=?
                AND e.status IN ("active","completed") AND e.payment_status IN ("verified","not_required")
             JOIN courses c ON c.id=ex.course_id
             WHERE ex.status="published" ORDER BY ex.scheduled_at ASC, ex.id DESC LIMIT 6',
            [$id, $id]
        );
        $results = DB::all(
            'SELECT ea.*, ex.title AS exam_title, c.title AS course_title, ex.pass_score
             FROM exam_attempts ea JOIN examinations ex ON ex.id=ea.exam_id
             JOIN courses c ON c.id=ex.course_id
             WHERE ea.student_id=? AND ea.submitted_at IS NOT NULL ORDER BY ea.submitted_at DESC LIMIT 5',
            [$id]
        );
        $announcements = DB::all(
            'SELECT a.*, CONCAT(u.first_name," ",u.last_name) AS author_name FROM announcements a
             JOIN users u ON u.id=a.author_id
             WHERE a.status="published" AND (a.audience="all" OR a.audience="students")
             ORDER BY COALESCE(a.published_at,a.created_at) DESC LIMIT 4'
        );
        $stats = [
            'enrolled'   => (int) DB::scalar('SELECT COUNT(*) FROM enrollments WHERE student_id=?', [$id]),
            'active'     => (int) DB::scalar('SELECT COUNT(*) FROM enrollments WHERE student_id=? AND status="active"', [$id]),
            'completed'  => (int) DB::scalar('SELECT COUNT(*) FROM enrollments WHERE student_id=? AND status="completed"', [$id]),
            'certificates' => (int) DB::scalar('SELECT COUNT(*) FROM certificates WHERE student_id=? AND status="active"', [$id]),
            'pending_payments' => (int) DB::scalar('SELECT COUNT(*) FROM payments WHERE student_id=? AND status="pending"', [$id]),
            'unread'     => (int) DB::scalar('SELECT COUNT(*) FROM messages WHERE receiver_id=? AND is_read=0', [$id]),
        ];
        $this->render('student/dashboard', [
            'title' => 'Student Dashboard', 'active' => 'student/dashboard', 'enrollments' => $enrollments,
            'assignments' => $assignments, 'exams' => $exams, 'results' => $results,
            'announcements' => $announcements, 'stats' => $stats,
        ], 'dashboard');
    }

    public function courses(): void
    {
        $id = auth()->id();
        if (is_post() && ($_POST['action'] ?? '') === 'enroll') {
            $this->csrfOrFail();
            $courseId = $this->int('course_id');
            $course = DB::one('SELECT * FROM courses WHERE id=? AND status="published"', [$courseId]);
            if (!$course) {
                flash('error', 'That course is not available.');
            } elseif (DB::scalar('SELECT COUNT(*) FROM enrollments WHERE student_id=? AND course_id=?', [$id, $courseId])) {
                flash('warning', 'You are already enrolled in this course.');
            } else {
                $missing = AcademicController::prerequisitesMissing($id, $courseId);
                if ($missing) {
                    flash('error', 'Complete these courses first: ' . implode(', ', $missing));
                    $this->go('student/courses');
                }
                $free = (float) $course['price'] <= 0;
                $cohortId = AcademicController::chooseCohort($courseId);
                try {
                    DB::begin();
                    $inserted = DB::query(
                        'INSERT IGNORE INTO enrollments (student_id,course_id,cohort_id,status,payment_status,enrolled_at,approved_at,approved_by,created_at,updated_at)
                         VALUES (?,?,?,?,?,NOW(),?,?,NOW(),NOW())',
                        [$id, $courseId, $cohortId, $free ? 'active' : 'pending', $free ? 'not_required' : 'pending', $free ? date('Y-m-d H:i:s') : null, $free ? 1 : null]
                    );
                    $enrollmentId = (int) DB::connect()->lastInsertId();
                    if ($inserted->rowCount() === 0) {
                        DB::commit();
                        flash('warning', 'You are already enrolled in this course.');
                        $this->go('student/courses');
                    }
                    DB::query('UPDATE courses SET enrolled_count=enrolled_count+1 WHERE id=?', [$courseId]);
                    DB::query(
                        'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                        [$id, 'Enrollment submitted', 'Your enrollment for ' . $course['title'] . ' has been recorded.', 'enrollment', 'student/courses']
                    );
                    DB::commit();
                    // Admission is confirmed at enrollment time, not after payment.
                    $letter = AdmissionService::issue($enrollmentId);
                    log_activity('enroll', 'courses', 'Student enrolled in course #' . $courseId);
                    flash($free ? 'success' : 'warning', $free
                        ? 'You are enrolled and your admission letter is ready.'
                        : 'Enrollment recorded and admission letter generated. Submit your payment reference to activate access.');
                    if (!$letter) {
                        flash('warning', 'Enrollment was saved, but the admission letter could not be generated. Please contact the Academy.');
                    }
                } catch (\Throwable $e) {
                    DB::rollback();
                    flash('error', 'Could not complete enrollment. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.'));
                }
            }
            $this->go('student/courses');
        }

        $enrolledSql = 'SELECT e.*, c.title, c.code, c.thumbnail, c.price, c.duration_hours, cat.name AS category_name,
                    al.id AS admission_letter_id, al.letter_number
             FROM enrollments e JOIN courses c ON c.id=e.course_id LEFT JOIN course_categories cat ON cat.id=c.category_id
             LEFT JOIN admission_letters al ON al.enrollment_id=e.id AND al.status="issued"
             WHERE e.student_id=? ORDER BY e.id DESC';
        $enrolledPager = TableQuery::paginate($enrolledSql, [$id], ['param' => 'enrolled_page']);
        $availableSql = 'SELECT c.*, cat.name AS category_name, CONCAT(u.first_name," ",u.last_name) AS instructor_name
             FROM courses c LEFT JOIN course_categories cat ON cat.id=c.category_id LEFT JOIN users u ON u.id=c.instructor_id
             WHERE c.status="published" AND c.id NOT IN (SELECT course_id FROM enrollments WHERE student_id=?)
             ORDER BY c.featured DESC, c.id DESC';
        $availablePager = TableQuery::paginate($availableSql, [$id], ['param' => 'available_page']);
        $this->render('student/courses', [
            'title' => 'My Courses', 'active' => 'student/courses', 'enrolled' => $enrolledPager['rows'],
            'available' => $availablePager['rows'], 'enrolledPager' => $enrolledPager,
            'availablePager' => $availablePager,
        ], 'dashboard');
    }

    public function course(): void
    {
        $courseId = $this->requireId('id', 'student/courses', 'Please choose a course from My Courses.');
        $enrollment = $this->enrollmentForCourse($courseId);
        if (!$enrollment) { $this->denyCourseAccess($courseId, 'You are not enrolled in this course.'); }
        $course = DB::one('SELECT c.*, cat.name AS category_name, CONCAT(u.first_name," ",u.last_name) AS instructor_name FROM courses c LEFT JOIN course_categories cat ON cat.id=c.category_id LEFT JOIN users u ON u.id=c.instructor_id WHERE c.id=?', [$courseId]);
        $modules = DB::all(
            'SELECT m.*, (SELECT COUNT(*) FROM lessons l WHERE l.module_id=m.id AND l.status="published") AS lesson_count
             FROM course_modules m WHERE m.course_id=? ORDER BY m.sort_order',
            [$courseId]
        );
        foreach ($modules as &$module) {
            $module['lessons'] = DB::all(
                'SELECT l.*, (SELECT COUNT(*) FROM lesson_progress lp WHERE lp.lesson_id=l.id AND lp.enrollment_id=?) AS is_done
                 FROM lessons l WHERE l.module_id=? AND l.status="published" ORDER BY l.sort_order',
                [$enrollment['id'], $module['id']]
            );
        }
        unset($module);
        $assignments = DB::all('SELECT * FROM assignments WHERE course_id=? AND status="published" ORDER BY due_date', [$courseId]);
        $exams = DB::all('SELECT * FROM examinations WHERE course_id=? AND status="published" ORDER BY id', [$courseId]);
        $quizzes = DB::all('SELECT * FROM quizzes WHERE course_id=? AND status="published" ORDER BY id', [$courseId]);
        $review = DB::one('SELECT * FROM reviews WHERE course_id=? AND student_id=?', [$courseId, auth()->id()]);
        $this->render('student/course', [
            'title' => $course['title'], 'active' => 'student/courses', 'course' => $course,
            'enrollment' => $enrollment, 'modules' => $modules, 'assignments' => $assignments, 'exams' => $exams,
            'quizzes' => $quizzes, 'review' => $review,
        ], 'dashboard');
    }

    public function lesson(): void
    {
        $courseId = $this->requireId('course', 'student/courses', 'Please choose a course from My Courses.');
        $lessonId = $this->requireId('id', 'student/course&id=' . $courseId, 'Please choose a lesson.');
        $enrollment = $this->enrollmentForCourse($courseId);
        if (!$enrollment) { $this->denyCourseAccess($courseId, 'You do not have access to this lesson.'); }
        $lesson = DB::one('SELECT * FROM lessons WHERE id=? AND course_id=? LIMIT 1', [$lessonId, $courseId]);
        if (!$lesson) { abort(404, 'Lesson not found.'); }
        if (!empty($lesson['available_from']) && strtotime($lesson['available_from']) > time()) {
            flash('warning', 'This lesson will be available from ' . date_fmt($lesson['available_from'], true) . '.');
            $this->go('student/course&id=' . $courseId);
        }
        $course = DB::one('SELECT * FROM courses WHERE id=?', [$courseId]);
        $materials = DB::all('SELECT * FROM learning_materials WHERE lesson_id=? ORDER BY sort_order', [$lessonId]);
        $neighbours = DB::all(
            'SELECT id,title FROM lessons WHERE course_id=? AND status="published" ORDER BY module_id, sort_order, id',
            [$courseId]
        );
        $previous = null; $next = null;
        foreach ($neighbours as $index => $row) {
            if ((int) $row['id'] === $lessonId) {
                $previous = $neighbours[$index - 1] ?? null;
                $next = $neighbours[$index + 1] ?? null;
            }
        }
        $isDone = (int) DB::scalar('SELECT COUNT(*) FROM lesson_progress WHERE enrollment_id=? AND lesson_id=?', [$enrollment['id'], $lessonId]) > 0;
        $this->render('student/lesson', [
            'title' => $lesson['title'], 'active' => 'student/courses', 'lesson' => $lesson,
            'course' => $course, 'enrollment' => $enrollment, 'materials' => $materials,
            'previous' => $previous, 'next' => $next, 'isDone' => $isDone,
        ], 'dashboard');
    }

    public function lessonComplete(): void
    {
        $this->csrfOrFail();
        $courseId = $this->requireId('course', 'student/courses', 'Please choose a course from My Courses.');
        $lessonId = $this->requireId('id', 'student/course&id=' . $courseId, 'Please choose a lesson.');
        $enrollment = $this->enrollmentForCourse($courseId);
        if (!$enrollment || !DB::scalar('SELECT COUNT(*) FROM lessons WHERE id=? AND course_id=?', [$lessonId, $courseId])) {
            $this->denyCourseAccess($courseId, 'Invalid lesson request.');
        }
        DB::query(
            'INSERT IGNORE INTO lesson_progress (enrollment_id,lesson_id,student_id,completed_at) VALUES (?,?,?,NOW())',
            [$enrollment['id'], $lessonId, auth()->id()]
        );
        $this->refreshProgress($enrollment['id']);
        flash('success', 'Lesson marked complete. Your progress has been updated.');
        $this->go('student/lesson&id=' . $lessonId . '&course=' . $courseId);
    }

    public function assignments(): void
    {
        $id = auth()->id();
        $sql = 'SELECT a.*, c.title AS course_title,
                       s.id AS submission_id, s.status AS submission_status, s.score, s.submitted_at
                FROM assignments a
                JOIN enrollments e ON e.course_id=a.course_id AND e.student_id=?
                    AND e.status IN ("active","completed") AND e.payment_status IN ("verified","not_required")
                JOIN courses c ON c.id=a.course_id
                LEFT JOIN assignment_submissions s ON s.assignment_id=a.id AND s.student_id=?
                WHERE a.status="published" ORDER BY a.due_date ASC, a.id DESC';
        [$sql, $params] = TableQuery::where(
            $sql, [$id, $id],
            ['a.title', 'a.description', 'a.instructions', 'c.title'],
            ['status' => ['column' => 'COALESCE(s.status,"not_submitted")', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('student/assignments', [
            'title' => 'Assignments', 'active' => 'student/assignments',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Title or course…'],
                ['name' => 'status', 'label' => 'Submission', 'type' => 'select', 'options' => [
                    'not_submitted' => 'Not submitted', 'submitted' => 'Submitted',
                    'under_review' => 'Under review', 'graded' => 'Graded', 'late' => 'Late',
                ], 'empty' => 'All submissions', 'width' => 'w-48'],
            ],
        ], 'dashboard');
    }

    public function assignment(): void
    {
        $id = $this->requireId('id', 'student/assignments', 'Please choose an assignment.');
        $assignment = DB::one(
            'SELECT a.*, c.title AS course_title FROM assignments a JOIN courses c ON c.id=a.course_id WHERE a.id=?',
            [$id]
        );
        if (!$assignment || !$this->enrollmentForCourse((int) $assignment['course_id'])) {
            $this->denyCourseAccess((int) ($assignment['course_id'] ?? 0), 'Assignment not available.');
        }
        $submission = DB::one('SELECT * FROM assignment_submissions WHERE assignment_id=? AND student_id=?', [$id, auth()->id()]);
        $this->render('student/assignment', [
            'title' => $assignment['title'], 'active' => 'student/assignments',
            'assignment' => $assignment, 'submission' => $submission,
        ], 'dashboard');
    }

    public function submitAssignment(): void
    {
        $this->csrfOrFail();
        $assignmentId = $this->requireId('id', 'student/assignments', 'Please choose an assignment.');
        $assignment = DB::one('SELECT * FROM assignments WHERE id=? AND status="published"', [$assignmentId]);
        if (!$assignment || !$this->enrollmentForCourse((int) $assignment['course_id'])) {
            $this->denyCourseAccess((int) ($assignment['course_id'] ?? 0), 'Invalid submission request.');
        }
        $existing = DB::one('SELECT * FROM assignment_submissions WHERE assignment_id=? AND student_id=?', [$assignmentId, auth()->id()]);
        if ($existing && $existing['status'] === 'graded') {
            flash('warning', 'This assignment has already been graded.');
            $this->go('student/assignment&id=' . $assignmentId);
        }
        $allowed = array_filter(array_map('trim', explode(',', $assignment['allowed_extensions'])));
        try {
            $path = Upload::file($_FILES['submission'] ?? [], 'assignments', $allowed ?: ['pdf', 'doc', 'docx'], (int) $assignment['max_file_size']);
            DB::begin();
            $locked = DB::one(
                'SELECT * FROM assignment_submissions WHERE assignment_id=? AND student_id=? FOR UPDATE',
                [$assignmentId, auth()->id()]
            );
            if ($locked && $locked['status'] === 'graded') {
                DB::commit();
                flash('warning', 'This assignment has already been graded.');
                $this->go('student/assignment&id=' . $assignmentId);
            }
            if (!$path && !$locked) { throw new \RuntimeException('Please choose a file to upload.'); }
            $path ??= $locked['file_path'];
            $enrollment = $this->enrollmentForCourse((int) $assignment['course_id']);
            DB::query(
                'INSERT INTO assignment_submissions (assignment_id,student_id,enrollment_id,file_path,comment,status,submitted_at,created_at,updated_at)
                 VALUES (?,?,?,?,?,"submitted",NOW(),NOW(),NOW())
                 ON DUPLICATE KEY UPDATE file_path=VALUES(file_path), comment=VALUES(comment),
                 status="submitted", submitted_at=NOW(), attempts=attempts+1, updated_at=NOW()',
                [$assignmentId, auth()->id(), $enrollment['id'], $path, $_POST['comment'] ?? '']
            );
            DB::query(
                'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                [$assignment['instructor_id'] ?: 1, 'New assignment submission', 'A student submitted ' . $assignment['title'], 'assignment', 'instructor/submissions']
            );
            DB::commit();
            log_activity('submit', 'assignments', 'Submitted assignment #' . $assignmentId);
            flash('success', 'Your assignment has been submitted.');
        } catch (\Throwable $e) {
            DB::rollback();
            flash('error', 'Could not submit the assignment. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.'));
        }
        $this->go('student/assignment&id=' . $assignmentId);
    }

    public function exams(): void
    {
        $id = auth()->id();
        $sql = 'SELECT ex.*, c.title AS course_title,
                    (SELECT COUNT(*) FROM exam_attempts ea WHERE ea.exam_id=ex.id AND ea.student_id=?) AS attempts,
                    (SELECT COUNT(*) FROM exam_attempts ea WHERE ea.exam_id=ex.id AND ea.student_id=? AND ea.submitted_at IS NOT NULL) AS submitted,
                    (SELECT MAX(score) FROM exam_attempts ea WHERE ea.exam_id=ex.id AND ea.student_id=?) AS best
             FROM examinations ex
             JOIN enrollments e ON e.course_id=ex.course_id AND e.student_id=?
                AND e.status IN ("active","completed") AND e.payment_status IN ("verified","not_required")
             JOIN courses c ON c.id=ex.course_id
             WHERE ex.status="published" ORDER BY ex.id DESC';
        $pagination = TableQuery::paginate($sql, [$id, $id, $id, $id]);
        $this->render('student/exams', [
            'title' => 'Examinations', 'active' => 'student/exams',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
        ], 'dashboard');
    }

    public function exam(): void
    {
        $examId = $this->requireId('id', 'student/exams', 'Please choose an examination.');
        $exam = DB::one('SELECT * FROM examinations WHERE id=? AND status="published"', [$examId]);
        if (!$exam || !$this->enrollmentForCourse((int) $exam['course_id'])) {
            $this->denyCourseAccess((int) ($exam['course_id'] ?? 0), 'Examination not available.');
        }
        $studentId = auth()->id();
        $attempt = null;

        // Serialise attempt creation. The unique keys on exam_attempts are the
        // final guard; this transaction keeps the attempt number sequential.
        DB::begin();
        try {
            $attempt = DB::one(
                'SELECT * FROM exam_attempts WHERE exam_id=? AND student_id=? AND status="in_progress" ORDER BY id DESC LIMIT 1 FOR UPDATE',
                [$examId, $studentId]
            );
            $attempts = (int) DB::scalar('SELECT COUNT(*) FROM exam_attempts WHERE exam_id=? AND student_id=?', [$examId, $studentId]);
            $submitted = (int) DB::scalar('SELECT COUNT(*) FROM exam_attempts WHERE exam_id=? AND student_id=? AND submitted_at IS NOT NULL', [$examId, $studentId]);

            if (!$attempt) {
                if ($attempts >= (int) $exam['max_attempts']) {
                    DB::commit();
                    flash('warning', 'You have used all available attempts for this examination.');
                    $this->go('student/exams');
                }
                if ($exam['prevent_duplicate'] && $submitted > 0) {
                    DB::commit();
                    flash('warning', 'This examination allows only one submission.');
                    $this->go('student/exams');
                }
                $deadline = date('Y-m-d H:i:s', time() + (int) $exam['duration_minutes'] * 60);
                DB::query(
                    'INSERT INTO exam_attempts (exam_id,student_id,attempt_number,started_at,deadline_at,max_score,status,created_at,updated_at)
                     VALUES (?,?,?,NOW(),?,?,"in_progress",NOW(),NOW())',
                    [$examId, $studentId, $attempts + 1, $deadline, $exam['max_score']]
                );
                $attempt = DB::one('SELECT * FROM exam_attempts WHERE id=?', [DB::connect()->lastInsertId()]);
            }
            DB::commit();
        } catch (\PDOException $e) {
            DB::rollback();
            // Another simultaneous request may have won the unique-key race.
            $attempt = DB::one(
                'SELECT * FROM exam_attempts WHERE exam_id=? AND student_id=? AND status="in_progress" ORDER BY id DESC LIMIT 1',
                [$examId, $studentId]
            );
            if (!$attempt) {
                flash('error', 'Could not start the examination. Please try again.');
                $this->go('student/exams');
            }
        } catch (\Throwable $e) {
            DB::rollback();
            throw $e;
        }
        $questions = DB::all('SELECT * FROM exam_questions WHERE exam_id=? ORDER BY sort_order, id', [$examId]);
        if ($exam['randomize_questions']) { shuffle($questions); }
        foreach ($questions as &$question) {
            $question['option_list'] = $question['choices'] ? array_values(array_filter(array_map('trim', explode('|', $question['choices'])))) : [];
            if ($exam['randomize_options']) { shuffle($question['option_list']); }
            if ($question['type'] === 'true_false') { $question['option_list'] = ['True', 'False']; }
        }
        unset($question);
        $secondsLeft = max(0, strtotime($attempt['deadline_at']) - time());
        $course = DB::one('SELECT title FROM courses WHERE id=?', [$exam['course_id']]);
        $this->render('student/exam', [
            'title' => $exam['title'], 'active' => 'student/exams', 'exam' => $exam,
            'attempt' => $attempt, 'questions' => $questions, 'secondsLeft' => $secondsLeft,
            'course' => $course,
        ], 'dashboard');
    }

    public function submitExam(): void
    {
        $this->csrfOrFail();
        $attemptId = $this->requireId('attempt_id', 'student/exams', 'Please choose an examination attempt.');
        $attempt = DB::one('SELECT * FROM exam_attempts WHERE id=? AND student_id=?', [$attemptId, auth()->id()]);
        $exam = $attempt ? DB::one('SELECT * FROM examinations WHERE id=?', [$attempt['exam_id']]) : null;
        if (!$exam) {
            flash('error', 'This examination attempt is no longer active.');
            $this->go('student/exams');
        }
        $questions = DB::all('SELECT * FROM exam_questions WHERE exam_id=?', [$exam['id']]);
        $answers = $_POST['answer'] ?? [];
        $earned = 0.0;
        $hasSubjective = false;

        DB::begin();
        try {
            $attempt = DB::one(
                'SELECT * FROM exam_attempts WHERE id=? AND student_id=? AND status="in_progress" FOR UPDATE',
                [$attemptId, auth()->id()]
            );
            if (!$attempt) {
                DB::commit();
                flash('error', 'This examination attempt is no longer active.');
                $this->go('student/exams');
            }
            foreach ($questions as $question) {
                $value = trim((string) ($answers[$question['id']] ?? ''));
                $correct = null;
                $points = 0.0;
                $type = $question['type'];
                if ($type === 'essay') {
                    $hasSubjective = true;
                } elseif ($type === 'matching') {
                    $expected = strtolower(preg_replace('/[^a-z0-9]/i', '', (string) $question['correct_answer']));
                    $given = strtolower(preg_replace('/[^a-z0-9]/i', '', $value));
                    $correct = $expected !== '' && $given === $expected;
                } elseif ($type === 'short_answer') {
                    $correct = mb_strtolower($value) === mb_strtolower(trim((string) $question['correct_answer']));
                } else {
                    $correct = $value !== '' && mb_strtolower($value) === mb_strtolower(trim((string) $question['correct_answer']));
                }
                if ($correct === true) { $points = (float) $question['points']; }
                if ($correct !== null || $type === 'essay') {
                    DB::query(
                        'INSERT INTO exam_answers (attempt_id,question_id,answer_text,selected_answer,is_correct,points_earned,created_at,updated_at)
                         VALUES (?,?,?,?,?,?,NOW(),NOW())
                         ON DUPLICATE KEY UPDATE answer_text=VALUES(answer_text), selected_answer=VALUES(selected_answer),
                         is_correct=VALUES(is_correct), points_earned=VALUES(points_earned), updated_at=NOW()',
                        [$attemptId, $question['id'], $type === 'essay' ? $value : null, $type === 'essay' ? null : $value,
                         $correct === null ? null : ($correct ? 1 : 0), $points]
                    );
                    $earned += $points;
                }
            }
            $auto = !empty($_POST['auto_submitted']) || strtotime($attempt['deadline_at']) < time();
            DB::query(
                'UPDATE exam_attempts SET submitted_at=NOW(), auto_submitted=?, score=?, status=?, updated_at=NOW() WHERE id=?',
                [$auto ? 1 : 0, $earned, $hasSubjective ? 'submitted' : 'graded', $attemptId]
            );
            DB::query(
                'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                [auth()->id(), 'Examination submitted', 'Your submission for ' . $exam['title'] . ' has been recorded.', 'exam', 'student/results']
            );
            DB::commit();
            $this->refreshProgressForExamEnrollment($exam['course_id']);
            flash('success', $hasSubjective
                ? 'Your answers were submitted. Essay questions will be graded by your instructor.'
                : 'Examination submitted. Your result is now available.');
        } catch (\Throwable $e) {
            DB::rollback();
            flash('error', 'Could not submit the examination: ' . $e->getMessage());
        }
        $this->go('student/results');
    }

    private function refreshProgressForExamEnrollment(int $courseId): void
    {
        $enrollment = $this->enrollmentForCourse($courseId);
        if ($enrollment && $enrollment['status'] === 'active') { $this->refreshProgress((int) $enrollment['id']); }
    }

    public function results(): void
    {
        $id = auth()->id();
        $sqlExams = 'SELECT ea.*, ex.title AS exam_title, ex.pass_score, c.title AS course_title,
                            (SELECT COUNT(*) FROM exam_questions q WHERE q.exam_id=ex.id) AS question_count
                     FROM exam_attempts ea JOIN examinations ex ON ex.id=ea.exam_id JOIN courses c ON c.id=ex.course_id
                     WHERE ea.student_id=? AND ea.submitted_at IS NOT NULL ORDER BY ea.submitted_at DESC, ea.id DESC';
        [$sqlExams, $paramsExams] = TableQuery::where(
            $sqlExams, [$id], ['ex.title', 'c.title'],
            ['result' => ['column' => 'CASE WHEN ea.score >= ex.pass_score THEN "passed" ELSE "failed" END', 'type' => 'string']],
            'q_exams'
        );
        $examPaginator = TableQuery::paginate($sqlExams, $paramsExams, ['param' => 'exams_page']);

        $sqlAssignments = 'SELECT s.*, a.title AS assignment_title, c.title AS course_title, a.max_score
                           FROM assignment_submissions s JOIN assignments a ON a.id=s.assignment_id JOIN courses c ON c.id=a.course_id
                           WHERE s.student_id=? AND s.status="graded" ORDER BY s.graded_at DESC, s.id DESC';
        [$sqlAssignments, $paramsAssignments] = TableQuery::where(
            $sqlAssignments, [$id], ['a.title', 'c.title'], [], 'q_assignments'
        );
        $assignmentPaginator = TableQuery::paginate($sqlAssignments, $paramsAssignments, ['param' => 'assignments_page']);

        $this->render('student/results', [
            'title' => 'My Results', 'active' => 'student/results',
            'exams' => $examPaginator['rows'], 'assignments' => $assignmentPaginator['rows'],
            'examPaginator' => $examPaginator, 'assignmentPaginator' => $assignmentPaginator,
        ], 'dashboard');
    }

    public function payments(): void
    {
        $id = auth()->id();
        if (is_post()) {
            $this->csrfOrFail();
            $courseId = $this->int('course_id');
            $course = DB::one('SELECT * FROM courses WHERE id=?', [$courseId]);
            $enrollment = DB::one('SELECT * FROM enrollments WHERE student_id=? AND course_id=?', [$id, $courseId]);
            $reference = strtoupper(trim((string) ($_POST['reference'] ?? '')));
            if (!$course || !$enrollment || $reference === '') {
                flash('error', 'Select a course and enter your transaction reference.');
            } elseif (DB::scalar('SELECT COUNT(*) FROM payments WHERE reference_number=?', [$reference])) {
                flash('error', 'That reference number has already been submitted.');
            } else {
                try {
                    DB::begin();
                    $proof = Upload::file($_FILES['proof'] ?? [], 'payments', array_merge(config('app.uploads.images'), ['pdf']));
                    $paymentId = DB::insert(
                        'INSERT INTO payments (student_id,enrollment_id,course_id,reference_number,amount,method,payer_name,payer_phone,transaction_date,proof_file,status,created_at,updated_at)
                         VALUES (?,?,?,?,?,?,?,?,?,?,"pending",NOW(),NOW())',
                        [
                            $id, $enrollment['id'], $courseId, $reference, $course['price'], $_POST['method'] ?? 'bank_transfer',
                            ($_POST['payer_name'] ?? '') ?: (user()['first_name'] . ' ' . user()['last_name']),
                            $_POST['payer_phone'] ?? user()['phone'],
                            !empty($_POST['transaction_date']) ? $_POST['transaction_date'] : date('Y-m-d'),
                            $proof,
                        ]
                    );
                    DB::query(
                        'INSERT INTO payment_transactions (payment_id,gateway,gateway_reference,event_type,status,amount,processed_at,created_at,updated_at)
                         VALUES (?,"manual",?,"reference_submitted","pending",?,NOW(),NOW(),NOW())',
                        [$paymentId, $reference, $course['price']]
                    );
                    DB::query(
                        'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                        [2, 'Payment awaiting verification', 'Reference ' . $reference . ' was submitted by ' . user()['first_name'], 'payment', 'admin/entity&entity=payments']
                    );
                    DB::commit();
                    log_activity('submit', 'payments', 'Payment reference ' . $reference . ' submitted');
                    flash('warning', 'Reference recorded. Access will be activated after our team verifies the payment.');
                } catch (\Throwable $e) {
                    DB::rollback();
                    flash('error', 'Could not record the payment reference. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.'));
                }
            }
            $this->go('student/payments');
        }
        $sql = 'SELECT p.*, c.title AS course_title FROM payments p LEFT JOIN courses c ON c.id=p.course_id
                WHERE p.student_id=? ORDER BY p.id DESC';
        [$sql, $params] = TableQuery::where(
            $sql, [$id],
            ['p.reference_number', 'p.method', 'p.payer_name', 'c.title', 'p.receipt_number'],
            ['status' => ['column' => 'p.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $enrollable = DB::all(
            'SELECT e.id AS enrollment_id, c.id AS course_id, c.title, c.price
             FROM enrollments e JOIN courses c ON c.id=e.course_id
             WHERE e.student_id=? AND e.payment_status="pending"',
            [$id]
        );
        $this->render('student/payments', [
            'title' => 'Payments', 'active' => 'student/payments',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'enrollable' => $enrollable,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Reference, course or receipt…'],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['pending' => 'Pending', 'verified' => 'Verified', 'rejected' => 'Rejected', 'refunded' => 'Refunded'], 'empty' => 'All statuses', 'width' => 'w-44'],
            ],
        ], 'dashboard');
    }

    public function pay(): void
    {
        // The actual form lives on the payments page; this route supports deep links.
        $this->go('student/payments');
    }

    private function ownedAdmissionLetter(int $id): ?array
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
             WHERE al.id = ? AND al.student_id = ? LIMIT 1',
            [$id, auth()->id()]
        );
    }

    public function admissionLetters(): void
    {
        $sql = 'SELECT al.*, c.title AS course_title, c.code AS course_code,
                       e.payment_status, e.status AS enrollment_status
                FROM admission_letters al
                JOIN courses c ON c.id = al.course_id
                JOIN enrollments e ON e.id = al.enrollment_id
                WHERE al.student_id = ?
                ORDER BY al.issued_at DESC, al.id DESC';
        [$sql, $params] = TableQuery::where(
            $sql,
            [auth()->id()],
            ['al.letter_number', 'al.verification_code', 'c.title', 'c.code'],
            ['status' => ['column' => 'e.payment_status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);

        $this->render('student/admission-letters', [
            'title' => 'My Admission Letters',
            'active' => 'student/admission-letters',
            'rows' => $pagination['rows'],
            'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Letter number or course…'],
                ['name' => 'status', 'label' => 'Payment', 'type' => 'select', 'options' => [
                    'verified' => 'Verified', 'pending' => 'Pending verification', 'not_required' => 'Not required',
                ], 'empty' => 'All payments', 'width' => 'w-48'],
            ],
        ], 'dashboard');
    }

    /** Browser preview of the admission letter; PDF download remains available. */
    public function admissionLetterPreview(): void
    {
        $id = $this->requireId('id', 'student/admission-letters', 'Please choose an admission letter.');
        $letter = $this->ownedAdmissionLetter($id);
        if (!$letter) { abort(403, 'Admission letter not found.'); }

        $this->render('student/admission-letter-preview', [
            'title' => 'Admission letter preview',
            'letter' => $letter,
        ], 'preview');
    }

    public function downloadAdmissionLetter(): void
    {
        $id = $this->requireId('id', 'student/admission-letters', 'Please choose an admission letter.');
        $letter = $this->ownedAdmissionLetter($id);
        if (!$letter) { abort(403, 'Admission letter not found.'); }
        if ($letter['status'] !== 'issued') { abort(403, 'This admission letter is no longer active.'); }

        log_activity('download', 'admissions', 'Admission letter ' . $letter['letter_number'] . ' downloaded');
        AdmissionService::pdf($id)->download($letter['letter_number'] . '.pdf');
    }

    public function certificates(): void
    {
        $sql = 'SELECT cert.*, c.title AS course_title, c.code AS course_code
             FROM certificates cert JOIN courses c ON c.id=cert.course_id
             WHERE cert.student_id=? ORDER BY cert.issued_at DESC';
        $pagination = TableQuery::paginate($sql, [auth()->id()]);
        $this->render('student/certificates', [
            'title' => 'My Certificates', 'active' => 'student/certificates',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
        ], 'dashboard');
    }

    /** Browser preview of a certificate; the PDF download remains available. */
    public function certificatePreview(): void
    {
        $id = $this->requireId('id', 'student/certificates', 'Please choose a certificate.');
        $cert = DB::one(
            'SELECT cert.*, CONCAT(u.first_name," ",u.last_name) AS student_name,
                    c.title AS course_title, c.code AS course_code,
                    CONCAT(iss.first_name," ",iss.last_name) AS signatory
             FROM certificates cert
             JOIN users u ON u.id=cert.student_id
             JOIN courses c ON c.id=cert.course_id
             LEFT JOIN users iss ON iss.id=cert.issued_by
             WHERE cert.id=? AND cert.student_id=? LIMIT 1',
            [$id, auth()->id()]
        );
        if (!$cert) { abort(403, 'Certificate not found.'); }

        $this->render('student/certificate-preview', [
            'title' => 'Certificate preview', 'cert' => $cert,
        ], 'preview');
    }

    public function downloadCertificate(): void
    {
        $id = $this->requireId('id', 'student/certificates', 'Please choose a certificate.');
        $cert = DB::one('SELECT * FROM certificates WHERE id=? AND student_id=?', [$id, auth()->id()]);
        if (!$cert) { abort(403, 'Certificate not found.'); }
        if ($cert['status'] !== 'active') { abort(403, 'This certificate has been revoked.'); }
        log_activity('download', 'certificates', 'Certificate ' . $cert['certificate_number'] . ' downloaded');
        CertificateService::pdf($id)->download($cert['certificate_number'] . '.pdf');
    }

    public function announcements(): void
    {
        $sql = 'SELECT a.*, CONCAT(u.first_name," ",u.last_name) AS author_name, c.title AS course_title
             FROM announcements a JOIN users u ON u.id=a.author_id LEFT JOIN courses c ON c.id=a.course_id
             WHERE a.status="published" AND (a.audience="all" OR a.audience="students")
             ORDER BY COALESCE(a.published_at,a.created_at) DESC';
        $pagination = TableQuery::paginate($sql);
        $this->render('student/announcements', [
            'title' => 'Announcements', 'active' => 'student/announcements',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
        ], 'dashboard');
    }

    public function messages(): void
    {
        $id = auth()->id();
        if (is_post()) {
            $this->csrfOrFail();
            $threadId = $this->int('thread_id');
            try {
                $attachment = MessageAttachments::store($_FILES['attachment'] ?? []);
            } catch (\RuntimeException $e) {
                flash('error', $e->getMessage());
                $this->go('student/messages' . ($threadId > 0 ? '&thread=' . $threadId : ''));
            }
            $result = MessageThreads::send(
                $id,
                $this->int('receiver_id'),
                (string) ($_POST['subject'] ?? ''),
                (string) ($_POST['body'] ?? ''),
                $attachment,
                $this->int('course_id') ?: null,
                $threadId
            );
            if ($result['error'] !== '') {
                flash('error', $result['error']);
                $this->go('student/messages' . ($threadId > 0 ? '&thread=' . $threadId : ''));
            }
            flash('success', $threadId > 0 ? 'Reply sent.' : 'Your message has been sent.');
            $this->go('student/messages&thread=' . $result['thread_id']);
        }

        $requestedThread = $this->int('thread');
        $thread = MessageThreads::forViewer($requestedThread, $id);
        if ($requestedThread > 0 && !$thread) {
            flash('error', 'That conversation is not available.');
        }
        $threads = MessageThreads::conversations($id);
        $history = $thread ? MessageThreads::history((int) $thread['id']) : [];
        if ($thread) { MessageThreads::markRead((int) $thread['id'], $id); }

        $instructors = DB::all(
            'SELECT DISTINCT u.id, CONCAT(u.first_name," ",u.last_name) AS name
             FROM users u JOIN course_instructors ci ON ci.instructor_id=u.id
             JOIN enrollments e ON e.course_id=ci.course_id WHERE e.student_id=? ORDER BY name',
            [$id]
        );
        if (!$instructors) {
            $instructors = DB::all('SELECT id, CONCAT(first_name," ",last_name) AS name FROM users WHERE role_id=3 AND status="active"');
        }
        $this->render('student/messages', [
            'title' => 'Messages', 'active' => 'student/messages',
            'pagination' => $threads['pagination'], 'conversations' => $threads['conversations'],
            'thread' => $thread, 'history' => $history,
            'otherName' => $thread ? MessageThreads::otherParty($thread, $id) : '',
            'instructors' => $instructors, 'viewerId' => $id,
        ], 'dashboard');
    }

    public function sendMessage(): void
    {
        $this->go('student/messages');
    }

    public function profile(): void
    {
        $row = DB::one(
            'SELECT u.*, sp.* FROM users u LEFT JOIN student_profiles sp ON sp.user_id=u.id WHERE u.id=?',
            [auth()->id()]
        );
        $this->render('student/profile', ['title' => 'My Profile', 'active' => 'student/profile', 'profile' => $row], 'dashboard');
    }

    public function profileSave(): void
    {
        $this->csrfOrFail();
        $id = auth()->id();
        $data = $this->validate([
            'first_name' => 'required|min:2|max:80',
            'last_name'  => 'required|min:2|max:80',
            'phone'      => 'required|min:7|max:30',
        ]);
        if ($data) {
            $avatar = Upload::file($_FILES['avatar'] ?? [], 'avatars', config('app.uploads.images'));
            $sql = 'UPDATE users SET first_name=?, last_name=?, phone=?' . ($avatar ? ', avatar=?' : '') . ', updated_at=NOW() WHERE id=?';
            $params = [$data['first_name'], $data['last_name'], $data['phone']];
            if ($avatar) { $params[] = $avatar; }
            $params[] = $id;
            DB::query($sql, $params);
            DB::query(
                'UPDATE student_profiles SET date_of_birth=?, gender=?, address=?, city=?, country=?, education_level=?, guardian_name=?, guardian_phone=?, bio=?, updated_at=NOW() WHERE user_id=?',
                [
                    !empty($_POST['date_of_birth']) ? $_POST['date_of_birth'] : null,
                    !empty($_POST['gender']) ? $_POST['gender'] : null, $_POST['address'] ?? '',
                    $_POST['city'] ?? '', $_POST['country'] ?? 'Uganda', $_POST['education_level'] ?? '',
                    $_POST['guardian_name'] ?? '', $_POST['guardian_phone'] ?? '', $_POST['bio'] ?? '', $id,
                ]
            );
            log_activity('update', 'profile', 'Student updated own profile');
            flash('success', 'Your profile has been updated.');
        }
        $this->go('student/profile');
    }
}
