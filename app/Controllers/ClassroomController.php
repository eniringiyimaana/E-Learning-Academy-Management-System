<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;
use App\Core\Upload;

/**
 * Live classroom: WebRTC peer signalling, presence and instructor recording.
 *
 * The video stream itself is peer-to-peer between the instructor's browser and
 * enrolled students. PHP only relays the small SDP/ICE signals and stores the
 * finished recording, which keeps the feature compatible with shared hosting.
 */
final class ClassroomController extends Controller
{
    /* ------------------------------------------------------------------ */
    /* Helpers                                                             */
    /* ------------------------------------------------------------------ */

    private function ajaxCsrfOrFail(): void
    {
        if (!csrf_valid()) {
            $this->json(['ok' => false, 'error' => 'Your session expired. Reload the classroom and try again.'], 419);
        }
    }

    private function ownedCourseIds(): array
    {
        $id = auth()->id();
        $rows = DB::all(
            'SELECT DISTINCT c.id FROM courses c
             LEFT JOIN course_instructors ci ON ci.course_id = c.id
             WHERE c.instructor_id = ? OR ci.instructor_id = ?',
            [$id, $id]
        );
        return array_map(static fn ($row) => (int) $row['id'], $rows);
    }

    private function enrolledCourseIds(): array
    {
        $rows = DB::all(
            'SELECT DISTINCT course_id FROM enrollments
             WHERE student_id = ? AND status IN ("active","completed")',
            [auth()->id()]
        );
        return array_map(static fn ($row) => (int) $row['course_id'], $rows);
    }

    private function ownsCourse(int $courseId): bool
    {
        return in_array($courseId, $this->ownedCourseIds(), true);
    }

    private function ownedSession(int $id): ?array
    {
        return DB::one(
            'SELECT cs.*, c.title AS course_title
             FROM classroom_sessions cs
             JOIN courses c ON c.id = cs.course_id
             LEFT JOIN course_instructors ci ON ci.course_id = c.id AND ci.instructor_id = ?
             WHERE cs.id = ? AND (cs.instructor_id = ? OR c.instructor_id = ? OR ci.instructor_id IS NOT NULL)
             LIMIT 1',
            [auth()->id(), $id, auth()->id(), auth()->id()]
        );
    }

    private function studentSession(int $id): ?array
    {
        return DB::one(
            'SELECT cs.*, c.title AS course_title,
                    CONCAT(u.first_name, " ", u.last_name) AS instructor_name
             FROM classroom_sessions cs
             JOIN courses c ON c.id = cs.course_id
             LEFT JOIN users u ON u.id = cs.instructor_id
             JOIN enrollments e ON e.course_id = c.id AND e.student_id = ? AND e.status IN ("active","completed")
             WHERE cs.id = ? LIMIT 1',
            [auth()->id(), $id]
        );
    }

    private function accessibleSession(int $id): ?array
    {
        return auth()->role() === 'instructor' ? $this->ownedSession($id) : $this->studentSession($id);
    }

    private function requestSession(): ?array
    {
        $id = $this->int('session_id') ?: $this->int('id');
        return $id > 0 ? $this->accessibleSession($id) : null;
    }

    private function sessionId(array $session): int
    {
        return (int) $session['id'];
    }

    private function meetingUrl(int $sessionId): string
    {
        $domain = strtolower(trim((string) config('app.meeting.jitsi_domain', 'meet.jit.si')));
        if (!preg_match('/^[a-z0-9.-]+$/', $domain)) { $domain = 'meet.jit.si'; }
        $secret = (string) config('app.meeting.jitsi_secret', 'ycbn-academy');
        $room = 'YCBN-' . strtoupper(substr(hash_hmac('sha256', (string) $sessionId, $secret), 0, 12));
        return 'https://' . $domain . '/' . $room;
    }

    private function activeParticipants(int $sessionId): array
    {
        return DB::all(
            'SELECT p.user_id, p.role, p.last_seen_at,
                    CONCAT(u.first_name, " ", u.last_name) AS name
             FROM classroom_participants p
             JOIN users u ON u.id = p.user_id
             WHERE p.session_id = ? AND p.left_at IS NULL
               AND p.last_seen_at >= DATE_SUB(NOW(), INTERVAL 2 MINUTE)
             ORDER BY p.role = "instructor" DESC, u.first_name ASC',
            [$sessionId]
        );
    }

    /* ------------------------------------------------------------------ */
    /* Pages                                                               */
    /* ------------------------------------------------------------------ */

    public function instructorIndex(): void
    {
        $ids = $this->ownedCourseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT cs.*, c.title AS course_title,
                       (SELECT COUNT(*) FROM classroom_participants p
                        WHERE p.session_id = cs.id AND p.role = 'student'
                          AND p.last_seen_at >= DATE_SUB(NOW(), INTERVAL 2 MINUTE)) AS attendees
                FROM classroom_sessions cs
                JOIN courses c ON c.id = cs.course_id
                WHERE cs.course_id IN ($in)
                ORDER BY FIELD(cs.status, 'live', 'scheduled', 'ended'),
                         COALESCE(cs.scheduled_at, cs.created_at) DESC, cs.id DESC";
        [$sql, $params] = TableQuery::where(
            $sql,
            $ids,
            ['cs.title', 'cs.description', 'c.title'],
            [
                'course' => ['column' => 'cs.course_id'],
                'status' => ['column' => 'cs.status', 'type' => 'string'],
            ]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all(
            'SELECT id, title FROM courses WHERE id IN (' . implode(',', array_fill(0, count($ids), '?')) . ') ORDER BY title',
            $ids
        ) : [];

        $this->render('instructor/classroom', [
            'title' => 'Live Classroom',
            'active' => 'instructor/classroom',
            'rows' => $pagination['rows'],
            'pagination' => $pagination,
            'courses' => $courses,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Session or course…'],
                ['name' => 'course', 'label' => 'Course', 'type' => 'select', 'options' => $courses, 'option_label' => 'title', 'option_value' => 'id'],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['scheduled' => 'Scheduled', 'live' => 'Live now', 'ended' => 'Ended'], 'empty' => 'All statuses', 'width' => 'w-40'],
            ],
        ], 'dashboard');
    }

    public function studentIndex(): void
    {
        $ids = $this->enrolledCourseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT cs.*, c.title AS course_title,
                       CONCAT(u.first_name, ' ', u.last_name) AS instructor_name
                FROM classroom_sessions cs
                JOIN courses c ON c.id = cs.course_id
                LEFT JOIN users u ON u.id = cs.instructor_id
                WHERE cs.course_id IN ($in)
                ORDER BY FIELD(cs.status, 'live', 'scheduled', 'ended'),
                         COALESCE(cs.scheduled_at, cs.created_at) DESC, cs.id DESC";
        [$sql, $params] = TableQuery::where(
            $sql,
            $ids,
            ['cs.title', 'cs.description', 'c.title', 'u.first_name', 'u.last_name'],
            [
                'course' => ['column' => 'cs.course_id'],
                'status' => ['column' => 'cs.status', 'type' => 'string'],
            ]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all(
            'SELECT id, title FROM courses WHERE id IN (' . implode(',', array_fill(0, count($ids), '?')) . ') ORDER BY title',
            $ids
        ) : [];

        $this->render('student/classroom', [
            'title' => 'Live Classroom',
            'active' => 'student/classroom',
            'rows' => $pagination['rows'],
            'pagination' => $pagination,
            'courses' => $courses,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Session, course or instructor…'],
                ['name' => 'course', 'label' => 'Course', 'type' => 'select', 'options' => $courses, 'option_label' => 'title', 'option_value' => 'id'],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['live' => 'Live now', 'scheduled' => 'Upcoming', 'ended' => 'Class ended'], 'empty' => 'All statuses', 'width' => 'w-44'],
            ],
        ], 'dashboard');
    }

    public function instructorLive(): void
    {
        $id = $this->requireId('id', 'instructor/classroom', 'Select a classroom session first.');
        $session = $this->ownedSession($id);
        if (!$session) { abort(404, 'Classroom session not found.'); }

        $this->render('instructor/classroom-live', [
            'title' => 'Live Classroom — ' . $session['title'],
            'active' => 'instructor/classroom',
            'session' => $session,
            'participants' => $this->activeParticipants($id),
            'sessionId' => $id,
            'userId' => auth()->id(),
            'instructorId' => (int) $session['instructor_id'],
            'csrf' => csrf_token(),
            'joinUrl' => route('classroom/join'),
            'pollUrl' => route('classroom/signal-poll&id=' . $id),
            'sendUrl' => route('classroom/signal-send'),
            'startUrl' => route('classroom/start'),
            'endUrl' => route('classroom/end'),
            'chatUrl' => route('classroom/chat-send'),
            'meetingUrl' => $this->meetingUrl($id),
            'scripts' => ['js/classroom.js'],
        ], 'dashboard');
    }

    public function studentLive(): void
    {
        $id = $this->requireId('id', 'student/classroom', 'Select a classroom session first.');
        $session = $this->studentSession($id);
        if (!$session) { abort(403, 'You are not enrolled in this classroom.'); }

        $this->render('student/classroom-live', [
            'title' => 'Live Classroom — ' . $session['title'],
            'active' => 'student/classroom',
            'session' => $session,
            'sessionId' => $id,
            'userId' => auth()->id(),
            'instructorId' => (int) $session['instructor_id'],
            'csrf' => csrf_token(),
            'joinUrl' => route('classroom/join'),
            'pollUrl' => route('classroom/signal-poll&id=' . $id),
            'sendUrl' => route('classroom/signal-send'),
            'chatUrl' => route('classroom/chat-send'),
            'meetingUrl' => $this->meetingUrl($id),
            'scripts' => ['js/classroom.js'],
        ], 'dashboard');
    }

    /* ------------------------------------------------------------------ */
    /* Scheduling and lifecycle                                            */
    /* ------------------------------------------------------------------ */

    public function schedule(): void
    {
        $this->csrfOrFail();
        $courseId = $this->int('course_id');
        $title = trim((string) $this->input('title'));
        if (!$this->ownsCourse($courseId) || $title === '') {
            flash('error', 'Choose one of your courses and enter a session title.');
            $this->go('instructor/classroom');
        }

        $raw = trim((string) $this->input('scheduled_at'));
        $timestamp = $raw !== '' ? strtotime($raw) : time() + 3600;
        if ($timestamp === false) { $timestamp = time() + 3600; }

        DB::insert(
            'INSERT INTO classroom_sessions (course_id, instructor_id, title, description, scheduled_at, status)
             VALUES (?, ?, ?, ?, ?, "scheduled")',
            [$courseId, auth()->id(), $title, trim((string) $this->input('description')), date('Y-m-d H:i:s', $timestamp)]
        );
        log_activity('create', 'classroom', 'Scheduled live class: ' . $title);
        flash('success', 'Live class scheduled. Open the room when you are ready to start.');
        $this->go('instructor/classroom');
    }

    public function classroomForm(): void
    {
        $id = $this->requireId('id', 'instructor/classroom', 'Select a classroom session to edit.');
        $session = $this->ownedSession($id);
        if (!$session) { abort(403, 'You cannot edit this classroom session.'); }

        $ids = $this->ownedCourseIds();
        $courses = $ids ? DB::all(
            'SELECT id, title FROM courses WHERE id IN (' . implode(',', array_fill(0, count($ids), '?')) . ') ORDER BY title',
            $ids
        ) : [];

        $this->render('instructor/classroom-form', [
            'title' => 'Edit Live Class',
            'active' => 'instructor/classroom',
            'session' => $session,
            'courses' => $courses,
        ], 'dashboard');
    }

    public function update(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $session = $id > 0 ? $this->ownedSession($id) : null;
        if (!$session) {
            flash('error', 'Classroom session not found.');
            $this->go('instructor/classroom');
        }

        $data = $this->validate([
            'title' => 'required|min:3|max:200',
            'course_id' => 'required|integer',
        ]);
        if (!$data) { $this->go('instructor/classroom-form&id=' . $id); }
        if (!$this->ownsCourse((int) $data['course_id'])) {
            flash('error', 'Choose one of your courses.');
            $this->go('instructor/classroom-form&id=' . $id);
        }

        $raw = trim((string) $this->input('scheduled_at'));
        $timestamp = $raw !== '' ? strtotime($raw) : false;
        $scheduledAt = $timestamp === false ? null : date('Y-m-d H:i:s', $timestamp);

        DB::query(
            'UPDATE classroom_sessions
             SET course_id = ?, title = ?, description = ?, scheduled_at = ?, updated_at = NOW()
             WHERE id = ?',
            [(int) $data['course_id'], $data['title'], trim((string) $this->input('description')), $scheduledAt, $id]
        );
        log_activity('update', 'classroom', 'Edited classroom session: ' . $data['title']);
        flash('success', 'Live class updated.');
        $this->go('instructor/classroom');
    }

    public function destroy(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $session = $id > 0 ? $this->ownedSession($id) : null;
        if (!$session) {
            flash('error', 'Classroom session not found.');
            $this->go('instructor/classroom');
        }
        if ($session['status'] === 'live') {
            flash('error', 'End the live class before deleting it.');
            $this->go('instructor/classroom');
        }

        // Participants, signals and chat messages cascade with the session.
        $old = (string) ($session['recording_path'] ?? '');
        DB::query('DELETE FROM classroom_sessions WHERE id = ?', [$id]);
        if ($old !== '') { Upload::delete($old); }

        log_activity('delete', 'classroom', 'Deleted classroom session #' . $id);
        flash('success', 'Live class and its chat history were deleted.');
        $this->go('instructor/classroom');
    }

    public function start(): void
    {
        $this->ajaxCsrfOrFail();
        $session = $this->requestSession();
        if (!$session || auth()->role() !== 'instructor') {
            $this->json(['ok' => false, 'error' => 'Session not found.'], 404);
        }

        DB::query(
            'UPDATE classroom_sessions
             SET status = "live", starts_at = NOW(), ends_at = NULL,
                 recording_status = "none", recording_path = NULL,
                 recording_size = NULL, duration_seconds = NULL
             WHERE id = ?',
            [$this->sessionId($session)]
        );
        // Clear stale signalling data from any previous session use,
        // then insert fresh "hello" signals for every student currently
        // in the room so the instructor's browser creates offers for them.
        DB::query('DELETE FROM classroom_signals WHERE session_id = ?', [$this->sessionId($session)]);
        $students = DB::all(
            'SELECT user_id FROM classroom_participants
             WHERE session_id = ? AND role = "student" AND left_at IS NULL',
            [$this->sessionId($session)]
        );
        foreach ($students as $student) {
            DB::insert(
                'INSERT INTO classroom_signals (session_id, from_user_id, to_user_id, kind, payload)
                 VALUES (?, ?, ?, "hello", ?)',
                [$this->sessionId($session), (int) $student['user_id'], auth()->id(), '{}']
            );
        }
        $this->json(['ok' => true, 'status' => 'live']);
    }

    public function end(): void
    {
        $this->ajaxCsrfOrFail();
        $session = $this->requestSession();
        if (!$session || auth()->role() !== 'instructor') {
            $this->json(['ok' => false, 'error' => 'Session not found.'], 404);
        }
        $id = $this->sessionId($session);
        DB::query(
            'UPDATE classroom_sessions SET status = "ended", ends_at = COALESCE(ends_at, NOW()) WHERE id = ?',
            [$id]
        );
        DB::query('UPDATE classroom_participants SET left_at = NOW() WHERE session_id = ? AND left_at IS NULL', [$id]);
        $this->json(['ok' => true, 'status' => 'ended']);
    }

    /* ------------------------------------------------------------------ */
    /* Presence and WebRTC signalling                                      */
    /* ------------------------------------------------------------------ */

    public function join(): void
    {
        $this->ajaxCsrfOrFail();
        $session = $this->requestSession();
        if (!$session) { $this->json(['ok' => false, 'error' => 'Session not found.'], 404); }

        $role = auth()->role() === 'instructor' ? 'instructor' : 'student';
        DB::query(
            'INSERT INTO classroom_participants (session_id, user_id, role, last_seen_at)
             VALUES (?, ?, ?, NOW())
             ON DUPLICATE KEY UPDATE last_seen_at = NOW(), left_at = NULL',
            [$this->sessionId($session), auth()->id(), $role]
        );

        // A "hello" lets the instructor know a student is ready to receive
        // an offer. Only send it when the session is live so we don't
        // accumulate stale hellos while the class is still scheduled.
        if ($role === 'student' && $session['status'] === 'live') {
            DB::insert(
                'INSERT INTO classroom_signals (session_id, from_user_id, to_user_id, kind, payload)
                 VALUES (?, ?, ?, "hello", ?)',
                [$this->sessionId($session), auth()->id(), (int) $session['instructor_id'], '{}']
            );
        }

        $this->json([
            'ok' => true,
            'status' => $session['status'],
            'participants' => $this->activeParticipants($this->sessionId($session)),
        ]);
    }

    public function signalSend(): void
    {
        $this->ajaxCsrfOrFail();
        $session = $this->requestSession();
        if (!$session) { $this->json(['ok' => false, 'error' => 'Session not found.'], 404); }

        $to = $this->int('to_user');
        $kind = (string) $this->input('kind');
        $payload = (string) $this->input('payload');
        $allowed = ['hello', 'offer', 'answer', 'candidate', 'leave'];
        if (!in_array($kind, $allowed, true) || $to <= 0 || strlen($payload) > 200000) {
            $this->json(['ok' => false, 'error' => 'Invalid signalling message.'], 422);
        }

        if (auth()->role() === 'instructor') {
            $validRecipient = (int) DB::scalar(
                'SELECT COUNT(*) FROM classroom_participants
                 WHERE session_id = ? AND user_id = ? AND role = "student"',
                [$this->sessionId($session), $to]
            );
        } else {
            $validRecipient = $to === (int) $session['instructor_id'];
        }
        if (!$validRecipient) { $this->json(['ok' => false, 'error' => 'Recipient is not in this classroom.'], 403); }

        DB::insert(
            'INSERT INTO classroom_signals (session_id, from_user_id, to_user_id, kind, payload)
             VALUES (?, ?, ?, ?, ?)',
            [$this->sessionId($session), auth()->id(), $to, $kind, $payload]
        );
        $this->json(['ok' => true]);
    }

    public function signalPoll(): void
    {
        $session = $this->requestSession();
        if (!$session) { $this->json(['ok' => false, 'error' => 'Session not found.'], 404); }

        $id = $this->sessionId($session);
        $after = $this->int('after');
        $chatAfter = $this->int('chat_after');
        $rows = DB::all(
            'SELECT id, from_user_id, kind, payload
             FROM classroom_signals
             WHERE session_id = ? AND to_user_id = ? AND consumed_at IS NULL AND id > ?
             ORDER BY id ASC LIMIT 100',
            [$id, auth()->id(), $after]
        );
        if ($rows) {
            $ids = array_map(static fn ($row) => (int) $row['id'], $rows);
            DB::query(
                'UPDATE classroom_signals SET consumed_at = NOW() WHERE id IN (' . implode(',', array_fill(0, count($ids), '?')) . ')',
                $ids
            );
        }
        DB::query('DELETE FROM classroom_signals WHERE consumed_at IS NOT NULL AND consumed_at < DATE_SUB(NOW(), INTERVAL 1 HOUR)');
        DB::query(
            'UPDATE classroom_participants SET last_seen_at = NOW()
             WHERE session_id = ? AND user_id = ? AND left_at IS NULL',
            [$id, auth()->id()]
        );

        $chat = DB::all(
            'SELECT m.id, m.user_id, m.role, m.message, m.created_at,
                    CONCAT(u.first_name, " ", u.last_name) AS name
             FROM classroom_messages m
             JOIN users u ON u.id = m.user_id
             WHERE m.session_id = ? AND m.id > ?
             ORDER BY m.id ASC LIMIT 100',
            [$id, $chatAfter]
        );
        $messages = array_map(static function ($row) {
            return [
                'id' => (int) $row['id'],
                'user_id' => (int) $row['user_id'],
                'role' => $row['role'],
                'name' => (string) $row['name'],
                'message' => (string) $row['message'],
                'time' => date('H:i', strtotime((string) $row['created_at'])),
            ];
        }, $chat);

        $signals = array_map(static function ($row) {
            return [
                'id' => (int) $row['id'],
                'from' => (int) $row['from_user_id'],
                'kind' => $row['kind'],
                'payload' => $row['payload'],
            ];
        }, $rows);

        $status = DB::scalar('SELECT status FROM classroom_sessions WHERE id = ?', [$id]);
        $this->json([
            'ok' => true,
            'signals' => $signals,
            'participants' => $this->activeParticipants($id),
            'messages' => $messages,
            'last_chat_id' => $messages ? (int) end($messages)['id'] : $chatAfter,
            'session' => [
                'id' => $id,
                'status' => $status,
                'recording_status' => $session['recording_status'],
            ],
            'last_id' => $signals ? (int) end($signals)['id'] : $after,
            'server_time' => date('c'),
        ]);
    }

    /* ------------------------------------------------------------------ */
    /* Live chat                                                           */
    /* ------------------------------------------------------------------ */

    public function chatSend(): void
    {
        $this->ajaxCsrfOrFail();
        $session = $this->requestSession();
        if (!$session) { $this->json(['ok' => false, 'error' => 'Session not found.'], 404); }

        $message = trim((string) $this->input('message'));
        // Strip control characters (but keep normal UTF-8 punctuation/emoji).
        $message = preg_replace('/[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]/u', '', $message) ?? $message;
        if ($message === '' || mb_strlen($message) > 1000) {
            $this->json(['ok' => false, 'error' => 'Enter a message between 1 and 1000 characters.'], 422);
        }

        $sid = $this->sessionId($session);
        $last = DB::one(
            'SELECT created_at FROM classroom_messages
             WHERE session_id = ? AND user_id = ? ORDER BY id DESC LIMIT 1',
            [$sid, auth()->id()]
        );
        if ($last && (int) strtotime((string) $last['created_at']) > time() - 1) {
            $this->json(['ok' => false, 'error' => 'Please wait a moment before sending another message.'], 429);
        }

        $role = auth()->role() === 'instructor' ? 'instructor' : 'student';
        $newId = DB::insert(
            'INSERT INTO classroom_messages (session_id, user_id, role, message) VALUES (?, ?, ?, ?)',
            [$sid, auth()->id(), $role, $message]
        );
        $user = auth()->user() ?: [];
        $name = trim((string) ($user['first_name'] ?? '') . ' ' . (string) ($user['last_name'] ?? ''));

        // Return the saved row so the sender can render it immediately; the
        // poll skips it later using its id (no duplicate messages).
        $this->json([
            'ok' => true,
            'message' => [
                'id' => (int) $newId,
                'user_id' => (int) auth()->id(),
                'role' => $role,
                'name' => $name,
                'message' => $message,
                'time' => date('H:i'),
            ],
        ]);
    }

    /* ------------------------------------------------------------------ */
    /* Legacy recording playback (read-only, for old stored recordings)    */
    /* ------------------------------------------------------------------ */

    public function recording(): void
    {
        $id = $this->int('id');
        $session = $id > 0 ? $this->accessibleSession($id) : null;
        if (!$session || empty($session['recording_path'])) { abort(404, 'Recording not found.'); }

        $path = ROOT . '/public/' . ltrim((string) $session['recording_path'], '/');
        $real = realpath($path);
        $uploadRoot = realpath(ROOT . '/public/uploads/classroom') ?: '';
        if (!$real || !is_file($real) || !str_starts_with($real, $uploadRoot)) {
            abort(404, 'Recording file is unavailable.');
        }

        $size = (int) filesize($real);
        $mime = (string) ($session['recording_mime'] ?: 'video/webm');
        $start = 0;
        $end = max(0, $size - 1);
        $partial = false;
        $range = $_SERVER['HTTP_RANGE'] ?? '';
        if ($size > 0 && is_string($range) && preg_match('/bytes=(\d*)-(\d*)/', $range, $m)) {
            $partial = true;
            if ($m[1] !== '') { $start = min($size - 1, (int) $m[1]); }
            if ($m[2] !== '') { $end = min($size - 1, (int) $m[2]); }
            if ($start > $end) { $start = 0; }
        }

        while (ob_get_level()) { ob_end_clean(); }
        http_response_code($partial ? 206 : 200);
        header('Content-Type: ' . $mime);
        header('Accept-Ranges: bytes');
        header('Cache-Control: private, max-age=3600');
        header('Content-Length: ' . ($end - $start + 1));
        if ($partial) { header('Content-Range: bytes ' . $start . '-' . $end . '/' . $size); }

        $handle = @fopen($real, 'rb');
        if ($handle === false) { abort(404, 'Recording could not be opened.'); }
        fseek($handle, $start);
        $remaining = $end - $start + 1;
        while ($remaining > 0 && !feof($handle)) {
            $buffer = fread($handle, min(8192, $remaining));
            if ($buffer === false || $buffer === '') { break; }
            echo $buffer;
            $remaining -= strlen($buffer);
        }
        fclose($handle);
        exit;
    }
}
