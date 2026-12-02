-- Idempotent upgrade: conversation threads for internal messages.
-- Safe to run multiple times and safe on a fresh install.
-- Adds message_threads, links messages.thread_id, and backfills all existing
-- messages into threads grouped by participant pair + course + subject so no
-- message history is lost.

CREATE TABLE IF NOT EXISTS message_threads (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  subject     VARCHAR(200) NOT NULL,
  user_a_id   INT UNSIGNED NOT NULL,
  user_b_id   INT UNSIGNED NOT NULL,
  course_id   INT UNSIGNED NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_thread_user_a FOREIGN KEY (user_a_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_thread_user_b FOREIGN KEY (user_b_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_thread_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL,
  KEY idx_thread_participants (user_a_id, user_b_id, updated_at),
  KEY idx_thread_updated (updated_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET @has_thread_column = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'messages' AND COLUMN_NAME = 'thread_id'
);
SET @ddl = IF(@has_thread_column = 0,
  'ALTER TABLE messages ADD COLUMN thread_id INT UNSIGNED NULL AFTER id',
  'SELECT 1');
PREPARE statement FROM @ddl; EXECUTE statement; DEALLOCATE PREPARE statement;

SET @has_thread_index = (
  SELECT COUNT(*) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'messages' AND INDEX_NAME = 'idx_msg_thread'
);
SET @ddl = IF(@has_thread_index = 0,
  'ALTER TABLE messages ADD KEY idx_msg_thread (thread_id, id)',
  'SELECT 1');
PREPARE statement FROM @ddl; EXECUTE statement; DEALLOCATE PREPARE statement;

SET @has_thread_fk = (
  SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'messages' AND CONSTRAINT_NAME = 'fk_msg_thread'
);
SET @ddl = IF(@has_thread_fk = 0,
  'ALTER TABLE messages ADD CONSTRAINT fk_msg_thread FOREIGN KEY (thread_id) REFERENCES message_threads(id) ON DELETE CASCADE',
  'SELECT 1');
PREPARE statement FROM @ddl; EXECUTE statement; DEALLOCATE PREPARE statement;

-- One thread per participant pair + course + normalised subject.
-- Legacy messages were manually typed with Re:/Fwd: prefixes, so strip those.
INSERT INTO message_threads (subject, user_a_id, user_b_id, course_id, created_at, updated_at)
SELECT
  TRIM(REPLACE(REPLACE(REPLACE(REPLACE(m.subject, 'Re: ', ''), 'RE: ', ''), 're: ', ''), 'Fwd: ', '')),
  LEAST(m.sender_id, m.receiver_id),
  GREATEST(m.sender_id, m.receiver_id),
  m.course_id,
  MIN(m.created_at),
  MAX(m.created_at)
FROM messages m
WHERE m.thread_id IS NULL
GROUP BY
  TRIM(REPLACE(REPLACE(REPLACE(REPLACE(m.subject, 'Re: ', ''), 'RE: ', ''), 're: ', ''), 'Fwd: ', '')),
  LEAST(m.sender_id, m.receiver_id),
  GREATEST(m.sender_id, m.receiver_id),
  m.course_id;

UPDATE messages m
JOIN message_threads t
  ON t.user_a_id = LEAST(m.sender_id, m.receiver_id)
 AND t.user_b_id = GREATEST(m.sender_id, m.receiver_id)
 AND t.course_id <=> m.course_id
 AND t.subject = TRIM(REPLACE(REPLACE(REPLACE(REPLACE(m.subject, 'Re: ', ''), 'RE: ', ''), 're: ', ''), 'Fwd: ', ''))
SET m.thread_id = t.id
WHERE m.thread_id IS NULL;
