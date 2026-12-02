<?php
namespace App\Services;

use App\Core\DB;
use App\Core\TableQuery;

/**
 * Conversation threads for internal messages.
 *
 * One thread always has exactly two participants. The pair is stored in a
 * canonical order (lower user id first) so a conversation is unique regardless
 * of who started it. All queries here are scoped to a viewer; nothing in this
 * class renders HTML.
 */
final class MessageThreads
{
    private const MAX_SUBJECT = 200;
    private const MAX_BODY = 20000;

    /** Strip manual Re:/Fwd: prefixes so a subject looks like a topic. */
    public static function cleanSubject(string $subject): string
    {
        $clean = trim($subject);
        while (preg_match('/^(?:(?:re|fwd|fw)\s*:\s*)+/i', $clean) === 1) {
            $clean = trim(preg_replace('/^(?:(?:re|fwd|fw)\s*:\s*)+/i', '', $clean) ?? $clean);
        }
        return mb_substr($clean, 0, self::MAX_SUBJECT);
    }

    /** Normalise a subject for display without mutating stored data. */
    public static function displaySubject(string $subject): string
    {
        return self::cleanSubject($subject);
    }

    /**
     * Paginated conversation list for a viewer, newest activity first.
     *
     * The viewer id appears only in WHERE / FROM subqueries so TableQuery's
     * COUNT wrapper keeps the placeholder count identical to the data query.
     *
     * @return array{pagination: array, conversations: array}
     */
    public static function conversations(int $viewerId, string $pageParam = 'thread_page'): array
    {
        $sql = "SELECT t.id, t.subject, t.course_id, t.user_a_id, t.user_b_id,
                       CONCAT(ua.first_name,' ',ua.last_name) AS user_a_name,
                       CONCAT(ub.first_name,' ',ub.last_name) AS user_b_name,
                       lm.id AS last_id, lm.body AS last_body, lm.created_at AS last_at,
                       lm.sender_id AS last_sender_id, lm.is_read AS last_is_read,
                       lm.attachment_name AS last_attachment_name,
                       lm.attachment_size AS last_attachment_size,
                       COALESCE(u.unread, 0) AS unread
                FROM message_threads t
                JOIN users ua ON ua.id=t.user_a_id
                JOIN users ub ON ub.id=t.user_b_id
                JOIN messages lm ON lm.id=(SELECT MAX(m2.id) FROM messages m2 WHERE m2.thread_id=t.id)
                LEFT JOIN (
                    SELECT thread_id, COUNT(*) AS unread
                    FROM messages WHERE receiver_id=? AND is_read=0 GROUP BY thread_id
                ) u ON u.thread_id=t.id
                WHERE t.user_a_id=? OR t.user_b_id=?
                ORDER BY lm.id DESC";
        $pagination = TableQuery::paginate($sql, [$viewerId, $viewerId, $viewerId], ['param' => $pageParam]);
        return ['pagination' => $pagination, 'conversations' => $pagination['rows']];
    }

    /** Fetch a thread only when the viewer is one of its two participants. */
    public static function forViewer(int $threadId, int $viewerId): ?array
    {
        if ($threadId <= 0) { return null; }
        $thread = DB::one(
            'SELECT t.*, CONCAT(ua.first_name," ",ua.last_name) AS user_a_name,
                    CONCAT(ub.first_name," ",ub.last_name) AS user_b_name
             FROM message_threads t
             JOIN users ua ON ua.id=t.user_a_id
             JOIN users ub ON ub.id=t.user_b_id
             WHERE t.id=?',
            [$threadId]
        );
        if (!$thread) { return null; }
        if ((int) $thread['user_a_id'] !== $viewerId && (int) $thread['user_b_id'] !== $viewerId) {
            return null;
        }
        return $thread;
    }

    /** Full history of a thread, oldest first so a conversation reads naturally. */
    public static function history(int $threadId): array
    {
        return DB::all(
            'SELECT m.*, CONCAT(u.first_name," ",u.last_name) AS sender_name
             FROM messages m JOIN users u ON u.id=m.sender_id
             WHERE m.thread_id=? ORDER BY m.id ASC',
            [$threadId]
        );
    }

    /** Mark only this thread's unread messages as read. */
    public static function markRead(int $threadId, int $viewerId): void
    {
        DB::query(
            'UPDATE messages SET is_read=1, read_at=NOW()
             WHERE thread_id=? AND receiver_id=? AND is_read=0',
            [$threadId, $viewerId]
        );
    }

    /** Name of the person on the other end of a thread. */
    public static function otherParty(array $thread, int $viewerId): string
    {
        if ((int) $thread['user_a_id'] === $viewerId) {
            return trim((string) ($thread['user_b_name'] ?? ''));
        }
        return trim((string) ($thread['user_a_name'] ?? ''));
    }

    /**
     * Send a message into a new or existing thread.
     *
     * When $threadId is given the recipient, subject and course are taken from
     * the thread itself, so a forged POST cannot redirect a reply to another
     * user. New threads use a canonical participant pair.
     *
     * @return array{thread_id: int, error: string}
     */
    public static function send(
        int $senderId,
        int $receiverId,
        string $subject,
        string $body,
        ?array $attachment,
        ?int $courseId = null,
        int $threadId = 0
    ): array {
        $subject = self::cleanSubject($subject);
        $body = trim($body);
        if ($body === '') {
            return ['thread_id' => 0, 'error' => 'Write a message before sending.'];
        }
        if (mb_strlen($body) > self::MAX_BODY) {
            return ['thread_id' => 0, 'error' => 'The message is too long.'];
        }

        if ($threadId > 0) {
            $thread = self::forViewer($threadId, $senderId);
            if (!$thread) {
                return ['thread_id' => 0, 'error' => 'That conversation is not available.'];
            }
            $targetThread = (int) $thread['id'];
            $receiver = (int) $thread['user_a_id'] === $senderId
                ? (int) $thread['user_b_id'] : (int) $thread['user_a_id'];
            $storedSubject = (string) $thread['subject'];
            $storedCourse = $thread['course_id'] !== null ? (int) $thread['course_id'] : null;
        } else {
            if ($receiverId <= 0 || $receiverId === $senderId || $subject === '') {
                return ['thread_id' => 0, 'error' => 'Choose a recipient and complete all fields.'];
            }
            $storedSubject = $subject;
            $storedCourse = $courseId;
            $receiver = $receiverId;
            $targetThread = (int) DB::insert(
                'INSERT INTO message_threads (subject,user_a_id,user_b_id,course_id,created_at,updated_at)
                 VALUES (?,?,?,?,NOW(),NOW())',
                [$storedSubject, min($senderId, $receiver), max($senderId, $receiver), $storedCourse]
            );
        }

        DB::query(
            'INSERT INTO messages
             (thread_id,sender_id,receiver_id,course_id,subject,body,attachment,attachment_name,attachment_size,attachment_mime,created_at,updated_at)
             VALUES (?,?,?,?,?,?,?,?,?,?,NOW(),NOW())',
            [
                $targetThread, $senderId, $receiver, $storedCourse, $storedSubject, $body,
                $attachment['path'] ?? null, $attachment['name'] ?? null,
                $attachment['size'] ?? null, $attachment['mime'] ?? null,
            ]
        );
        DB::query('UPDATE message_threads SET updated_at=NOW() WHERE id=?', [$targetThread]);

        return ['thread_id' => $targetThread, 'error' => ''];
    }
}
