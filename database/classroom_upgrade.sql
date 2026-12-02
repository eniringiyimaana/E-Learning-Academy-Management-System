-- ============================================================================
-- YCBN Career & Leadership Academy — live classroom upgrade
-- Run this once on installations created before the classroom feature.
-- Safe to run more than once (CREATE TABLE IF NOT EXISTS).
-- ============================================================================

CREATE TABLE IF NOT EXISTS classroom_sessions (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id        INT UNSIGNED NOT NULL,
  instructor_id    INT UNSIGNED NOT NULL,
  title            VARCHAR(200) NOT NULL,
  description      TEXT NULL,
  scheduled_at     DATETIME NULL,
  starts_at        DATETIME NULL,
  ends_at          DATETIME NULL,
  status           ENUM('scheduled','live','ended') NOT NULL DEFAULT 'scheduled',
  recording_path   VARCHAR(255) NULL,
  recording_mime   VARCHAR(80) NULL DEFAULT 'video/webm',
  recording_size   INT UNSIGNED NULL,
  recording_status ENUM('none','uploading','ready','failed') NOT NULL DEFAULT 'none',
  duration_seconds INT UNSIGNED NULL,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_classroom_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_classroom_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_classroom_course_status (course_id, status),
  KEY idx_classroom_instructor_scheduled (instructor_id, scheduled_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS classroom_participants (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  session_id   INT UNSIGNED NOT NULL,
  user_id      INT UNSIGNED NOT NULL,
  role         ENUM('instructor','student') NOT NULL,
  last_seen_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  left_at      DATETIME NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_classroom_participant (session_id, user_id),
  CONSTRAINT fk_cp_session FOREIGN KEY (session_id) REFERENCES classroom_sessions(id) ON DELETE CASCADE,
  CONSTRAINT fk_cp_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_cp_active (session_id, last_seen_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS classroom_signals (
  id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  session_id   INT UNSIGNED NOT NULL,
  from_user_id INT UNSIGNED NOT NULL,
  to_user_id   INT UNSIGNED NOT NULL,
  kind         ENUM('hello','offer','answer','candidate','leave') NOT NULL,
  payload      MEDIUMTEXT NULL,
  consumed_at  DATETIME NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cs_session FOREIGN KEY (session_id) REFERENCES classroom_sessions(id) ON DELETE CASCADE,
  CONSTRAINT fk_cs_from FOREIGN KEY (from_user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_cs_to FOREIGN KEY (to_user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_cs_delivery (session_id, to_user_id, consumed_at, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Live chat transcript. Re-run this upgrade file on installations that
-- already have the classroom tables to add the chat feature.
CREATE TABLE IF NOT EXISTS classroom_messages (
  id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  session_id   INT UNSIGNED NOT NULL,
  user_id      INT UNSIGNED NOT NULL,
  role         ENUM('instructor','student') NOT NULL,
  message      VARCHAR(1000) NOT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cm_session FOREIGN KEY (session_id) REFERENCES classroom_sessions(id) ON DELETE CASCADE,
  CONSTRAINT fk_cm_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_cm_timeline (session_id, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Optional demo session, linked to seeded course 1 and instructor 3.
INSERT INTO classroom_sessions (course_id, instructor_id, title, description, scheduled_at, status)
SELECT 1, 3, 'Live session: Career guidance and personal development',
       'Join the live room for guided speaking practice and feedback.',
       DATE_ADD(NOW(), INTERVAL 1 DAY), 'scheduled'
WHERE NOT EXISTS (SELECT 1 FROM classroom_sessions WHERE title = 'Live session: Career guidance and personal development');
