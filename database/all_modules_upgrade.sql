-- ============================================================================
-- YCBN Career & Leadership Academy — all-modules upgrade
-- Safe to run more than once. Works on MySQL 5.7+/8.x and MariaDB 10.4+.
-- Adds every module introduced after the original release.
-- ============================================================================

SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS intakes (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code        VARCHAR(40) NOT NULL UNIQUE,
  name        VARCHAR(120) NOT NULL,
  start_date  DATE NOT NULL,
  end_date    DATE NULL,
  status      ENUM('planned','open','closed') NOT NULL DEFAULT 'planned',
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS cohorts (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  intake_id   INT UNSIGNED NOT NULL,
  course_id   INT UNSIGNED NOT NULL,
  name        VARCHAR(120) NOT NULL,
  capacity    INT UNSIGNED NULL,
  status      ENUM('planned','open','closed') NOT NULL DEFAULT 'open',
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_cohort_intake FOREIGN KEY (intake_id) REFERENCES intakes(id) ON DELETE CASCADE,
  CONSTRAINT fk_cohort_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  UNIQUE KEY uq_cohort (intake_id, course_id, name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS course_prerequisites (
  id                    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id             INT UNSIGNED NOT NULL,
  prerequisite_course_id INT UNSIGNED NOT NULL,
  minimum_score         DECIMAL(6,2) NULL,
  created_at            DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_prereq_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_prereq_required FOREIGN KEY (prerequisite_course_id) REFERENCES courses(id) ON DELETE CASCADE,
  UNIQUE KEY uq_prereq (course_id, prerequisite_course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS calendar_events (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title        VARCHAR(200) NOT NULL,
  description  TEXT NULL,
  event_type   ENUM('class','exam','assignment','holiday','general') NOT NULL DEFAULT 'general',
  starts_at    DATETIME NOT NULL,
  ends_at      DATETIME NULL,
  course_id    INT UNSIGNED NULL,
  cohort_id    INT UNSIGNED NULL,
  instructor_id INT UNSIGNED NULL,
  location     VARCHAR(150) NULL,
  created_by   INT UNSIGNED NULL,
  status       ENUM('draft','published','cancelled') NOT NULL DEFAULT 'published',
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_cal_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL,
  CONSTRAINT fk_cal_cohort FOREIGN KEY (cohort_id) REFERENCES cohorts(id) ON DELETE SET NULL,
  CONSTRAINT fk_cal_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_cal_start (starts_at, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS gradebook_entries (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  enrollment_id INT UNSIGNED NOT NULL,
  title         VARCHAR(150) NOT NULL,
  category      ENUM('exam','assignment','quiz','participation','manual') NOT NULL DEFAULT 'manual',
  source_id     INT UNSIGNED NULL,
  score         DECIMAL(8,2) NOT NULL DEFAULT 0,
  max_score     DECIMAL(8,2) NOT NULL DEFAULT 100,
  weight        TINYINT UNSIGNED NOT NULL DEFAULT 100,
  letter_grade  VARCHAR(4) NULL,
  published     TINYINT(1) NOT NULL DEFAULT 1,
  graded_by     INT UNSIGNED NULL,
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_grade_enroll FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE CASCADE,
  KEY idx_grade_enroll (enrollment_id, published)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS reviews (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id   INT UNSIGNED NOT NULL,
  student_id  INT UNSIGNED NOT NULL,
  rating      TINYINT UNSIGNED NOT NULL,
  title       VARCHAR(150) NULL,
  body        TEXT NULL,
  status      ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  moderated_by INT UNSIGNED NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_review_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_review_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_review (course_id, student_id),
  KEY idx_review_status (status, course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS forum_categories (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id   INT UNSIGNED NULL,
  name        VARCHAR(150) NOT NULL,
  description TEXT NULL,
  status      ENUM('open','closed') NOT NULL DEFAULT 'open',
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_forum_cat_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS forum_topics (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id  INT UNSIGNED NOT NULL,
  course_id    INT UNSIGNED NULL,
  user_id      INT UNSIGNED NOT NULL,
  title        VARCHAR(200) NOT NULL,
  body         TEXT NOT NULL,
  is_pinned    TINYINT(1) NOT NULL DEFAULT 0,
  is_locked    TINYINT(1) NOT NULL DEFAULT 0,
  status       ENUM('open','hidden','closed') NOT NULL DEFAULT 'open',
  last_post_at DATETIME NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_topic_cat FOREIGN KEY (category_id) REFERENCES forum_categories(id) ON DELETE CASCADE,
  CONSTRAINT fk_topic_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_topic_cat (category_id, status, last_post_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS forum_posts (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  topic_id   INT UNSIGNED NOT NULL,
  user_id    INT UNSIGNED NOT NULL,
  body       TEXT NOT NULL,
  status     ENUM('visible','hidden') NOT NULL DEFAULT 'visible',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_post_topic FOREIGN KEY (topic_id) REFERENCES forum_topics(id) ON DELETE CASCADE,
  CONSTRAINT fk_post_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_post_topic (topic_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS email_queue (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id     INT UNSIGNED NULL,
  to_email    VARCHAR(150) NOT NULL,
  subject     VARCHAR(200) NOT NULL,
  body        TEXT NOT NULL,
  status      ENUM('pending','sent','failed') NOT NULL DEFAULT 'pending',
  attempts    TINYINT UNSIGNED NOT NULL DEFAULT 0,
  send_at     DATETIME NULL,
  sent_at     DATETIME NULL,
  error       TEXT NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_email_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_email_status (status, send_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS consents (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id     INT UNSIGNED NOT NULL,
  kind        ENUM('terms','privacy','marketing') NOT NULL,
  accepted    TINYINT(1) NOT NULL DEFAULT 1,
  accepted_at DATETIME NULL,
  ip_address  VARCHAR(45) NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_consent_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_consent (user_id, kind)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS gdpr_requests (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id      INT UNSIGNED NOT NULL,
  type         ENUM('export','delete') NOT NULL,
  status       ENUM('pending','completed','rejected') NOT NULL DEFAULT 'pending',
  file_path    VARCHAR(255) NULL,
  reviewed_by  INT UNSIGNED NULL,
  notes        TEXT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  completed_at DATETIME NULL,
  CONSTRAINT fk_gdpr_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_gdpr_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS api_tokens (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id      INT UNSIGNED NOT NULL,
  name         VARCHAR(100) NOT NULL,
  token_hash   VARCHAR(64) NOT NULL UNIQUE,
  last_used_at DATETIME NULL,
  expires_at   DATETIME NULL,
  status       ENUM('active','revoked') NOT NULL DEFAULT 'active',
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_api_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS backups (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  filename    VARCHAR(180) NOT NULL UNIQUE,
  size_bytes  INT UNSIGNED NOT NULL DEFAULT 0,
  created_by  INT UNSIGNED NULL,
  status      ENUM('complete','failed') NOT NULL DEFAULT 'complete',
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_backup_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS proctoring_events (
  id             BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  exam_attempt_id INT UNSIGNED NOT NULL,
  quiz_attempt_id INT UNSIGNED NULL,
  event_type     ENUM('tab_blur','tab_focus','fullscreen_exit','paste','copy','disconnect') NOT NULL,
  detail         VARCHAR(255) NULL,
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_proc_exam FOREIGN KEY (exam_attempt_id) REFERENCES exam_attempts(id) ON DELETE CASCADE,
  KEY idx_proc_attempt (exam_attempt_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS question_bank (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id    INT UNSIGNED NULL,
  instructor_id INT UNSIGNED NULL,
  type         ENUM('multiple_choice','true_false','short_answer','essay','matching') NOT NULL DEFAULT 'multiple_choice',
  question     TEXT NOT NULL,
  options_json TEXT NULL,
  answer_json  TEXT NULL,
  points       DECIMAL(6,2) NOT NULL DEFAULT 1.00,
  explanation  TEXT NULL,
  status       ENUM('draft','published') NOT NULL DEFAULT 'published',
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_bank_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL,
  CONSTRAINT fk_bank_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS grading_rubrics (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id    INT UNSIGNED NOT NULL,
  title        VARCHAR(150) NOT NULL,
  criteria_json TEXT NOT NULL,
  total_points DECIMAL(8,2) NOT NULL DEFAULT 100.00,
  status       ENUM('draft','published') NOT NULL DEFAULT 'published',
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_rubric_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS certificate_renewals (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  certificate_id INT UNSIGNED NOT NULL,
  student_id    INT UNSIGNED NOT NULL,
  reason        TEXT NULL,
  status        ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  reviewed_by   INT UNSIGNED NULL,
  review_notes  TEXT NULL,
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  decided_at    DATETIME NULL,
  CONSTRAINT fk_renew_cert FOREIGN KEY (certificate_id) REFERENCES certificates(id) ON DELETE CASCADE,
  CONSTRAINT fk_renew_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_renew_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS alumni_profiles (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id          INT UNSIGNED NOT NULL UNIQUE,
  graduation_year  YEAR NULL,
  employment_status ENUM('employed','self_employed','studying','unemployed') NULL,
  employer         VARCHAR(150) NULL,
  job_title        VARCHAR(150) NULL,
  linkedin         VARCHAR(255) NULL,
  bio              TEXT NULL,
  is_public        TINYINT(1) NOT NULL DEFAULT 1,
  status           ENUM('pending','approved','hidden') NOT NULL DEFAULT 'pending',
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_alumni_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS parent_links (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id  INT UNSIGNED NOT NULL,
  parent_id   INT UNSIGNED NOT NULL,
  relationship VARCHAR(60) NOT NULL DEFAULT 'Parent',
  status      ENUM('pending','active','revoked') NOT NULL DEFAULT 'active',
  created_by  INT UNSIGNED NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_parent_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_parent_user FOREIGN KEY (parent_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_parent_link (student_id, parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS coupons (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code        VARCHAR(40) NOT NULL UNIQUE,
  type        ENUM('percent','fixed') NOT NULL DEFAULT 'percent',
  value       DECIMAL(10,2) NOT NULL,
  course_id   INT UNSIGNED NULL,
  max_uses    INT UNSIGNED NULL,
  used_count  INT UNSIGNED NOT NULL DEFAULT 0,
  starts_at   DATETIME NULL,
  expires_at  DATETIME NULL,
  status      ENUM('active','disabled') NOT NULL DEFAULT 'active',
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_coupon_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS payment_installments (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  payment_id  INT UNSIGNED NOT NULL,
  sequence    TINYINT UNSIGNED NOT NULL,
  amount      DECIMAL(10,2) NOT NULL,
  due_date    DATE NULL,
  status      ENUM('pending','paid','refunded') NOT NULL DEFAULT 'pending',
  reference_number VARCHAR(100) NULL,
  paid_at     DATETIME NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_installment_pay FOREIGN KEY (payment_id) REFERENCES payments(id) ON DELETE CASCADE,
  UNIQUE KEY uq_installment (payment_id, sequence)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS gateway_webhook_events (
  id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gateway     VARCHAR(40) NOT NULL,
  event_id    VARCHAR(150) NOT NULL,
  event_type  VARCHAR(100) NULL,
  payload     TEXT NULL,
  status      ENUM('received','processed','ignored','failed') NOT NULL DEFAULT 'received',
  error       TEXT NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_gateway_event (gateway, event_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS translations (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  locale     VARCHAR(20) NOT NULL,
  `key`      VARCHAR(150) NOT NULL,
  value      TEXT NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_translation (locale, `key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS scheduled_reports (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name         VARCHAR(150) NOT NULL,
  report_type  VARCHAR(40) NOT NULL,
  frequency    ENUM('daily','weekly','monthly') NOT NULL DEFAULT 'weekly',
  recipient    VARCHAR(150) NOT NULL,
  course_id    INT UNSIGNED NULL,
  status       ENUM('active','paused') NOT NULL DEFAULT 'active',
  next_run_at  DATETIME NULL,
  last_run_at  DATETIME NULL,
  created_by   INT UNSIGNED NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_sched_next (status, next_run_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='users' AND COLUMN_NAME='language')=0, 'ALTER TABLE users ADD COLUMN language VARCHAR(20) NOT NULL DEFAULT ''en'' AFTER status', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='lessons' AND COLUMN_NAME='available_from')=0, 'ALTER TABLE lessons ADD COLUMN available_from DATETIME NULL AFTER is_preview', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='payments' AND COLUMN_NAME='gateway')=0, 'ALTER TABLE payments ADD COLUMN gateway VARCHAR(40) NOT NULL DEFAULT ''manual'' AFTER method', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='payments' AND COLUMN_NAME='gateway_order_id')=0, 'ALTER TABLE payments ADD COLUMN gateway_order_id VARCHAR(120) NULL AFTER gateway', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='payments' AND COLUMN_NAME='currency')=0, 'ALTER TABLE payments ADD COLUMN currency VARCHAR(10) NOT NULL DEFAULT ''UGX'' AFTER amount', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='payments' AND COLUMN_NAME='paid_at')=0, 'ALTER TABLE payments ADD COLUMN paid_at DATETIME NULL AFTER verified_at', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='payments' AND COLUMN_NAME='coupon_code')=0, 'ALTER TABLE payments ADD COLUMN coupon_code VARCHAR(40) NULL AFTER currency', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='payments' AND COLUMN_NAME='discount_amount')=0, 'ALTER TABLE payments ADD COLUMN discount_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00 AFTER coupon_code', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='enrollments' AND COLUMN_NAME='cohort_id')=0, 'ALTER TABLE enrollments ADD COLUMN cohort_id INT UNSIGNED NULL AFTER course_id', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='courses' AND COLUMN_NAME='rating_count')=0, 'ALTER TABLE courses ADD COLUMN rating_count INT UNSIGNED NOT NULL DEFAULT 0 AFTER rating', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='certificates' AND COLUMN_NAME='expires_at')=0, 'ALTER TABLE certificates ADD COLUMN expires_at DATE NULL AFTER completion_date', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='certificates' AND COLUMN_NAME='renewal_count')=0, 'ALTER TABLE certificates ADD COLUMN renewal_count INT UNSIGNED NOT NULL DEFAULT 0 AFTER expires_at', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='assignments' AND COLUMN_NAME='rubric_id')=0, 'ALTER TABLE assignments ADD COLUMN rubric_id INT UNSIGNED NULL AFTER max_score', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='exam_attempts' AND COLUMN_NAME='proctor_enabled')=0, 'ALTER TABLE exam_attempts ADD COLUMN proctor_enabled TINYINT(1) NOT NULL DEFAULT 0 AFTER auto_submitted', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='quiz_questions' AND COLUMN_NAME='bank_item_id')=0, 'ALTER TABLE quiz_questions ADD COLUMN bank_item_id INT UNSIGNED NULL AFTER sort_order', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='quiz_attempts' AND COLUMN_NAME='attempt_number')=0, 'ALTER TABLE quiz_attempts ADD COLUMN attempt_number TINYINT UNSIGNED NOT NULL DEFAULT 1 AFTER enrollment_id', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;
SET @sql = IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='quiz_attempts' AND COLUMN_NAME='deadline_at')=0, 'ALTER TABLE quiz_attempts ADD COLUMN deadline_at DATETIME NULL AFTER started_at', 'SELECT 1'); PREPARE pbi_stmt FROM @sql; EXECUTE pbi_stmt; DEALLOCATE PREPARE pbi_stmt;

INSERT IGNORE INTO roles (name, slug, description) VALUES ('Parent','parent','Parent or guardian of an enrolled student');

INSERT IGNORE INTO permissions (id, name, slug, module) VALUES
 (29,'Manage intakes','intakes.manage','academic'), (30,'Manage cohorts','cohorts.manage','academic'),
 (31,'Manage prerequisites','prerequisites.manage','academic'), (32,'Manage calendar','calendar.manage','academic'),
 (33,'Manage quizzes','quizzes.manage','assessment'), (34,'Grade quizzes','quizzes.grade','assessment'),
 (35,'Manage question bank','question_bank.manage','assessment'), (36,'Manage rubrics','rubrics.manage','assessment'),
 (37,'View proctoring','proctoring.view','assessment'), (38,'Moderate reviews','reviews.moderate','community'),
 (39,'Moderate forum','forum.moderate','community'), (40,'Manage gateway','gateway.manage','payments'),
 (41,'Issue refunds','refunds.issue','payments'), (42,'Manage coupons','coupons.manage','payments'),
 (43,'View gradebook','gradebook.view','students'), (44,'Manage gradebook','gradebook.manage','students'),
 (45,'Manage email queue','email.manage','system'), (46,'Manage API tokens','api.manage','system'),
 (47,'Manage backups','backups.manage','system'), (48,'Manage translations','translations.manage','system'),
 (49,'Handle data requests','gdpr.manage','system'), (50,'Manage renewals','renewals.manage','certificates'),
 (51,'Manage alumni','alumni.manage','students'), (52,'Manage parental links','parents.manage','students'),
 (53,'Manage bulk data','bulk.manage','system'), (54,'Manage scheduled reports','reports.schedule','reports');

INSERT IGNORE INTO role_permissions (role_id, permission_id) SELECT 1, id FROM permissions;
INSERT IGNORE INTO role_permissions (role_id, permission_id) SELECT 2, id FROM permissions WHERE id NOT IN (4,16,28);
INSERT IGNORE INTO role_permissions (role_id, permission_id) SELECT 3, id FROM permissions WHERE id IN (29,30,32,33,34,35,36,37,43,44);
INSERT IGNORE INTO role_permissions (role_id, permission_id) SELECT 4, id FROM permissions WHERE id IN (38,39);

INSERT IGNORE INTO forum_categories (id, name, description) VALUES
 (1,'General discussion','Questions and conversation about Academy life');
INSERT IGNORE INTO translations (locale, `key`, value) VALUES
 ('en','nav.dashboard','Dashboard'), ('en','nav.messages','Messages'), ('en','nav.notifications','Notifications'),
 ('en','nav.profile','My profile'), ('en','nav.signout','Sign out'), ('en','common.save','Save');

SET FOREIGN_KEY_CHECKS = 1;
