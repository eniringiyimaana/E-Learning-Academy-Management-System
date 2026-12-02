<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;

final class QuizController extends Controller
{
    private function ownedQuiz(int $quizId): ?array
    {
        $ids = DB::all('SELECT id FROM courses WHERE instructor_id=?', [auth()->id()]);
        $ids = array_column($ids, 'id');
        if (!$ids) { return null; }
        $in = implode(',', array_fill(0, count($ids), '?'));
        return DB::one("SELECT * FROM quizzes WHERE id=? AND course_id IN ($in) LIMIT 1", array_merge([$quizId], $ids));
    }

    private function denyQuizAccess(int $courseId): void
    {
        $pending = (bool) DB::scalar(
            'SELECT COUNT(*) FROM enrollments WHERE student_id=? AND course_id=? AND payment_status="pending"',
            [auth()->id(), $courseId]
        );
        if ($pending) {
            flash('warning', 'Course access is locked until your payment is confirmed. Submit your payment reference and wait for verification.');
            $this->go('student/courses');
        }
        abort(403, 'You are not enrolled in this course.');
    }

    private function courses(): array
    {
        return DB::all('SELECT id, title FROM courses WHERE instructor_id=? AND status="published" ORDER BY title', [auth()->id()]);
    }

    public function instructorIndex(): void
    {
        $courses = $this->courses();
        $sql = 'SELECT q.*, c.title AS course_title,
                       (SELECT COUNT(*) FROM quiz_questions qq WHERE qq.quiz_id=q.id) AS question_count,
                       (SELECT COUNT(*) FROM quiz_attempts qa WHERE qa.quiz_id=q.id) AS attempts
                FROM quizzes q JOIN courses c ON c.id=q.course_id';
        $filters = [];
        if (!role_is('admin', 'super_admin')) {
            $sql .= ' WHERE q.instructor_id=?';
            $filters[] = auth()->id();
        }
        $sql .= ' ORDER BY q.id DESC';
        [$sql, $params] = TableQuery::where($sql, $filters, ['q.title', 'c.title']);
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('instructor/quizzes', [
            'title' => 'Quizzes', 'active' => 'instructor/quizzes',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Quiz or course…']],
        ], 'dashboard');
    }

    public function form(): void
    {
        $id = $this->int('id');
        $quiz = $id ? $this->ownedQuiz($id) : null;
        if ($id && !$quiz) { abort(403, 'Quiz not found.'); }
        $this->render('instructor/quiz-form', [
            'title' => $quiz ? 'Edit quiz' : 'New quiz', 'active' => 'instructor/quizzes',
            'quiz' => $quiz, 'courses' => $this->courses(),
        ], 'dashboard');
    }

    public function save(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $courseId = $this->int('course_id');
        $title = trim((string) ($_POST['title'] ?? ''));
        if ($title === '' || $courseId <= 0) {
            flash('error', 'Quiz title and course are required.');
            $this->go('instructor/quiz-form' . ($id ? '&id=' . $id : ''));
        }
        $fields = [
            'course_id' => $courseId,
            'instructor_id' => auth()->id(),
            'title' => $title,
            'description' => trim((string) ($_POST['description'] ?? '')),
            'time_limit_minutes' => max(1, $this->int('time_limit_minutes', 30)),
            'pass_score' => max(0, (float) ($_POST['pass_score'] ?? 50)),
            'max_attempts' => max(1, min(10, $this->int('max_attempts', 2))),
            'randomize_questions' => !empty($_POST['randomize_questions']) ? 1 : 0,
            'randomize_options' => !empty($_POST['randomize_options']) ? 1 : 0,
            'show_results' => !empty($_POST['show_results']) ? 1 : 0,
            'status' => in_array($_POST['status'] ?? '', ['draft', 'published', 'closed'], true) ? $_POST['status'] : 'published',
            'due_date' => !empty($_POST['due_date']) ? date('Y-m-d H:i:s', strtotime($_POST['due_date'])) : null,
        ];
        try {
            if ($id) {
                $quiz = $this->ownedQuiz($id);
                if (!$quiz) { abort(403); }
                $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
                DB::query("UPDATE quizzes SET $sets, updated_at=NOW() WHERE id=?", array_merge(array_values($fields), [$id]));
            } else {
                $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
                $marks = implode(',', array_fill(0, count($fields), '?'));
                DB::query("INSERT INTO quizzes ($cols,created_at,updated_at) VALUES ($marks,NOW(),NOW())", array_values($fields));
            }
            flash('success', 'Quiz saved.');
        } catch (\Throwable $e) {
            flash('error', 'Could not save quiz. ' . (config('app.debug') ? $e->getMessage() : ''));
        }
        $this->go('instructor/quizzes');
    }

    public function questions(): void
    {
        $id = $this->int('id');
        $quiz = $this->ownedQuiz($id);
        if (!$quiz) { abort(403, 'Quiz not found.'); }
        $rows = DB::all('SELECT * FROM quiz_questions WHERE quiz_id=? ORDER BY sort_order, id', [$id]);
        foreach ($rows as &$row) {
            $row['options'] = DB::all('SELECT * FROM quiz_options WHERE question_id=? ORDER BY sort_order, id', [$row['id']]);
        }
        unset($row);
        $bank = DB::all('SELECT * FROM question_bank WHERE status="published" AND (course_id=? OR course_id IS NULL) ORDER BY id DESC', [$quiz['course_id']]);
        $this->render('instructor/quiz-questions', [
            'title' => 'Quiz questions', 'active' => 'instructor/quizzes',
            'quiz' => $quiz, 'rows' => $rows, 'bank' => $bank,
        ], 'dashboard');
    }

    public function questionSave(): void
    {
        $this->csrfOrFail();
        $quizId = $this->int('quiz_id');
        $quiz = $this->ownedQuiz($quizId);
        if (!$quiz) { abort(403); }
        $bankId = $this->int('bank_item_id');
        $type = (string) ($_POST['type'] ?? 'multiple_choice');
        $question = trim((string) ($_POST['question'] ?? ''));
        if ($bankId > 0) {
            $item = DB::one('SELECT * FROM question_bank WHERE id=?', [$bankId]);
            if ($item) {
                $type = $item['type'];
                $question = $item['question'];
            }
        }
        if ($question === '') {
            flash('error', 'Question text is required.');
            $this->go('instructor/quiz-questions&id=' . $quizId);
        }
        try {
            DB::begin();
            $questionId = (int) DB::insert(
                'INSERT INTO quiz_questions (quiz_id,type,question,points,sort_order,bank_item_id,explanation,created_at,updated_at)
                 VALUES (?,?,?,?,?,?,?,NOW(),NOW())',
                [$quizId, $type, $question, max(0, (float) ($_POST['points'] ?? 1)), $this->int('sort_order'), $bankId ?: null, trim((string) ($_POST['explanation'] ?? ''))]
            );
            if ($bankId > 0) {
                $options = json_decode(DB::scalar('SELECT options_json FROM question_bank WHERE id=?', [$bankId]) ?: '[]', true) ?: [];
            } else {
                $options = [];
                foreach (preg_split('/\r?\n/', (string) ($_POST['options'] ?? '')) ?: [] as $line) {
                    $line = trim($line);
                    if ($line === '') { continue; }
                    $correct = str_starts_with($line, '*') ? 1 : 0;
                    $options[] = ['text' => ltrim($line, '* '), 'correct' => $correct, 'match' => ''];
                }
                if ($type === 'true_false' && count($options) < 2) {
                    $options = [['text' => 'True', 'correct' => 1, 'match' => ''], ['text' => 'False', 'correct' => 0, 'match' => '']];
                }
            }
            foreach ($options as $i => $option) {
                DB::query(
                    'INSERT INTO quiz_options (question_id,option_text,is_correct,match_value,sort_order) VALUES (?,?,?,?,?)',
                    [$questionId, $option['text'] ?? '', !empty($option['correct']) ? 1 : 0, $option['match'] ?? null, $i]
                );
            }
            DB::commit();
            flash('success', 'Question added.');
        } catch (\Throwable $e) {
            DB::rollback();
            flash('error', 'Could not add question. ' . (config('app.debug') ? $e->getMessage() : ''));
        }
        $this->go('instructor/quiz-questions&id=' . $quizId);
    }

    public function questionDelete(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $question = DB::one('SELECT qq.*, q.instructor_id FROM quiz_questions qq JOIN quizzes q ON q.id=qq.quiz_id WHERE qq.id=?', [$id]);
        if (!$question || (int) $question['instructor_id'] !== auth()->id()) { abort(403); }
        DB::query('DELETE FROM quiz_questions WHERE id=?', [$id]);
        flash('success', 'Question removed.');
        $this->go('instructor/quiz-questions&id=' . $question['quiz_id']);
    }

    public function studentIndex(): void
    {
        $sql = 'SELECT q.*, c.title AS course_title,
                       (SELECT COUNT(*) FROM quiz_attempts qa WHERE qa.quiz_id=q.id AND qa.student_id=?) AS my_attempts,
                       (SELECT MAX(score) FROM quiz_attempts qa WHERE qa.quiz_id=q.id AND qa.student_id=?) AS best_score,
                       (SELECT COALESCE(SUM(qq.points),0) FROM quiz_questions qq WHERE qq.quiz_id=q.id) AS max_score
                FROM quizzes q
                JOIN enrollments e ON e.course_id=q.course_id AND e.student_id=?
                    AND e.status IN ("active","completed")
                    AND e.payment_status IN ("verified","not_required")
                JOIN courses c ON c.id=q.course_id
                WHERE q.status="published"';
        [$sql, $params] = TableQuery::where($sql, [auth()->id(), auth()->id(), auth()->id()], ['q.title', 'c.title']);
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('student/quizzes', [
            'title' => 'Quizzes', 'active' => 'student/quizzes',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Quiz or course…']],
        ], 'dashboard');
    }

    private function ownedAttempt(int $attemptId): ?array
    {
        return DB::one('SELECT * FROM quiz_attempts WHERE id=? AND student_id=?', [$attemptId, auth()->id()]);
    }

    public function take(): void
    {
        $quizId = $this->int('id');
        $quiz = DB::one('SELECT * FROM quizzes WHERE id=? AND status="published"', [$quizId]);
        if (!$quiz) { abort(404, 'Quiz not found.'); }
        $allowed = DB::scalar(
            'SELECT COUNT(*) FROM enrollments WHERE student_id=? AND course_id=?
             AND status IN ("active","completed") AND payment_status IN ("verified","not_required")',
            [auth()->id(), $quiz['course_id']]
        );
        if (!$allowed) { $this->denyQuizAccess((int) $quiz['course_id']); }
        if ($quiz['due_date'] && strtotime($quiz['due_date']) < time()) {
            flash('warning', 'The due date for this quiz has passed.');
            $this->go('student/quizzes');
        }
        $attempt = DB::one(
            'SELECT * FROM quiz_attempts WHERE quiz_id=? AND student_id=? AND status="in_progress" ORDER BY id DESC LIMIT 1',
            [$quizId, auth()->id()]
        );
        if (!$attempt) {
            $attempts = (int) DB::scalar('SELECT COUNT(*) FROM quiz_attempts WHERE quiz_id=? AND student_id=?', [$quizId, auth()->id()]);
            if ($attempts >= (int) $quiz['max_attempts']) {
                flash('warning', 'You have used all attempts for this quiz.');
                $this->go('student/quizzes');
            }
            $enrollmentId = (int) DB::scalar(
                'SELECT id FROM enrollments WHERE student_id=? AND course_id=?
                 AND status IN ("active","completed") AND payment_status IN ("verified","not_required") ORDER BY id DESC LIMIT 1',
                [auth()->id(), $quiz['course_id']]
            );
            $attemptId = (int) DB::insert(
                'INSERT INTO quiz_attempts (quiz_id,student_id,enrollment_id,attempt_number,started_at,status,max_score,created_at,updated_at)
                 VALUES (?,?,?,?,NOW(),"in_progress",0,NOW(),NOW())',
                [$quizId, auth()->id(), $enrollmentId ?: null, $attempts + 1]
            );
            $attempt = $this->ownedAttempt($attemptId);
        }
        if (!$attempt) { abort(500, 'Could not start quiz attempt.'); }
        $questions = DB::all('SELECT * FROM quiz_questions WHERE quiz_id=? ORDER BY ' . ($quiz['randomize_questions'] ? 'RAND()' : 'sort_order, id'), [$quizId]);
        $max = 0;
        foreach ($questions as &$question) {
            $max += (float) $question['points'];
            $question['options'] = DB::all(
                'SELECT * FROM quiz_options WHERE question_id=? ORDER BY ' . ($quiz['randomize_options'] ? 'RAND()' : 'sort_order, id'),
                [$question['id']]
            );
        }
        unset($question);
        DB::query('UPDATE quiz_attempts SET max_score=?, deadline_at=DATE_ADD(NOW(), INTERVAL ? MINUTE) WHERE id=?', [$max, (int) $quiz['time_limit_minutes'], $attempt['id']]);
        $this->render('student/quiz-take', [
            'title' => $quiz['title'], 'active' => 'student/quizzes',
            'quiz' => $quiz, 'attempt' => $attempt, 'questions' => $questions,
        ], 'dashboard');
    }

    public function submit(): void
    {
        $this->csrfOrFail();
        $attemptId = $this->int('attempt_id');
        $attempt = $this->ownedAttempt($attemptId);
        if (!$attempt || $attempt['status'] !== 'in_progress') { abort(403); }
        $quiz = DB::one('SELECT * FROM quizzes WHERE id=?', [$attempt['quiz_id']]);
        $questions = DB::all('SELECT * FROM quiz_questions WHERE quiz_id=?', [$quiz['id']]);
        $score = 0.0;
        $manual = false;
        try {
            DB::begin();
            foreach ($questions as $question) {
                $type = $question['type'];
                $selected = (int) ($_POST['answer_' . $question['id']] ?? 0);
                $text = trim((string) ($_POST['text_' . $question['id']] ?? ''));
                $correct = null;
                $earned = 0.0;
                if (in_array($type, ['multiple_choice', 'true_false', 'matching'], true) && $selected > 0) {
                    $option = DB::one('SELECT * FROM quiz_options WHERE id=? AND question_id=?', [$selected, $question['id']]);
                    if ($option) {
                        $correct = (int) $option['is_correct'] === 1;
                        $earned = $correct ? (float) $question['points'] : 0;
                    }
                } elseif (in_array($type, ['short_answer', 'essay'], true)) {
                    $manual = true;
                }
                $score += $earned;
                DB::query(
                    'INSERT INTO quiz_answers (attempt_id,question_id,selected_option_id,answer_text,is_correct,points_earned,created_at,updated_at)
                     VALUES (?,?,?,?,?,?,NOW(),NOW())
                     ON DUPLICATE KEY UPDATE selected_option_id=VALUES(selected_option_id), answer_text=VALUES(answer_text),
                       is_correct=VALUES(is_correct), points_earned=VALUES(points_earned), updated_at=NOW()',
                    [$attemptId, $question['id'], $selected ?: null, $text ?: null, $correct === null ? null : ($correct ? 1 : 0), $earned]
                );
            }
            $status = $manual ? 'submitted' : 'graded';
            DB::query(
                'UPDATE quiz_attempts SET score=?, max_score=?, status=?, submitted_at=NOW(), updated_at=NOW() WHERE id=?',
                [$score, (float) $attempt['max_score'], $status, $attemptId]
            );
            DB::commit();
        } catch (\Throwable $e) {
            DB::rollback();
            flash('error', 'Could not submit quiz. ' . (config('app.debug') ? $e->getMessage() : ''));
            $this->go('student/quiz&id=' . $quiz['id']);
        }
        notify_user(auth()->id(), 'Quiz submitted', 'Your attempt for ' . $quiz['title'] . ' was recorded.', 'quiz', 'student/quizzes');
        flash($manual ? 'warning' : 'success', $manual
            ? 'Submitted. Written answers will appear in manual grading.'
            : 'Quiz graded. Result: ' . round($score, 2) . ' / ' . $attempt['max_score']);
        $this->go('student/quizzes');
    }

    public function grading(): void
    {
        $sql = 'SELECT qa.*, q.title AS quiz_title, u.first_name, u.last_name,
                       qq.question, qq.points, ans.id AS answer_id, ans.answer_text, ans.points_earned
                FROM quiz_answers ans
                JOIN quiz_attempts qa ON qa.id=ans.attempt_id
                JOIN quizzes q ON q.id=qa.quiz_id
                JOIN quiz_questions qq ON qq.id=ans.question_id
                JOIN users u ON u.id=qa.student_id
                WHERE ans.is_correct IS NULL AND qa.status="submitted"';
        if (!role_is('admin', 'super_admin')) {
            $sql .= ' AND q.instructor_id=?';
        }
        $sql .= ' ORDER BY qa.id, qq.sort_order';
        $params = role_is('admin', 'super_admin') ? [] : [auth()->id()];
        $rows = DB::all($sql, $params);
        $this->render('instructor/quiz-grading', [
            'title' => 'Quiz grading', 'active' => 'instructor/quiz-grading', 'rows' => $rows,
        ], 'dashboard');
    }

    public function gradeAnswer(): void
    {
        $this->csrfOrFail();
        $answerId = $this->int('id');
        $answer = DB::one(
            'SELECT ans.*, qa.id AS attempt_id, q.instructor_id FROM quiz_answers ans
             JOIN quiz_attempts qa ON qa.id=ans.attempt_id JOIN quizzes q ON q.id=qa.quiz_id WHERE ans.id=?',
            [$answerId]
        );
        if (!$answer || (int) $answer['instructor_id'] !== auth()->id()) { abort(403); }
        $points = max(0, (float) ($_POST['points'] ?? 0));
        DB::query(
            'UPDATE quiz_answers SET points_earned=?, is_correct=?, graded_by=?, graded_at=NOW(), updated_at=NOW() WHERE id=?',
            [$points, $points > 0 ? 1 : 0, auth()->id(), $answerId]
        );
        $remaining = (int) DB::scalar('SELECT COUNT(*) FROM quiz_answers WHERE attempt_id=? AND is_correct IS NULL', [$answer['attempt_id']]);
        if ($remaining === 0) {
            $total = (float) DB::scalar('SELECT COALESCE(SUM(points_earned),0) FROM quiz_answers WHERE attempt_id=?', [$answer['attempt_id']]);
            $max = (float) DB::scalar('SELECT max_score FROM quiz_attempts WHERE id=?', [$answer['attempt_id']]);
            DB::query('UPDATE quiz_attempts SET score=?, status="graded", updated_at=NOW() WHERE id=?', [$total, $answer['attempt_id']]);
            $attempt = DB::one('SELECT * FROM quiz_attempts WHERE id=?', [$answer['attempt_id']]);
            notify_user((int) $attempt['student_id'], 'Quiz graded', 'Your quiz attempt has been graded: ' . round($total, 2) . ' / ' . $max, 'quiz', 'student/quizzes');
        }
        flash('success', 'Answer graded.');
        $this->go('instructor/quiz-grading');
    }
}
