-- ============================================================================
-- YCBN Career & Leadership Academy — MySQL schema
-- Compatible with MySQL 5.7+/8.x and MariaDB 10.4+
-- Charset: utf8mb4 | Engine: InnoDB | All PK/FK/unique/indexes declared.
-- ============================================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ---------------------------------------------------------------------------
-- Identity and access control
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS roles (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(60) NOT NULL,
  slug        VARCHAR(60) NOT NULL UNIQUE,
  description VARCHAR(255) NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS permissions (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  slug        VARCHAR(100) NOT NULL UNIQUE,
  module      VARCHAR(60) NOT NULL,
  description VARCHAR(255) NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_permissions_module (module)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS role_permissions (
  role_id       INT UNSIGNED NOT NULL,
  permission_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (role_id, permission_id),
  CONSTRAINT fk_rp_role FOREIGN KEY (role_id) REFERENCES roles(id) ON DELETE CASCADE,
  CONSTRAINT fk_rp_permission FOREIGN KEY (permission_id) REFERENCES permissions(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS users (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  role_id          INT UNSIGNED NOT NULL,
  first_name       VARCHAR(80) NOT NULL,
  last_name        VARCHAR(80) NOT NULL,
  email            VARCHAR(150) NOT NULL UNIQUE,
  phone            VARCHAR(30) NULL,
  password_hash    VARCHAR(255) NOT NULL,
  avatar           VARCHAR(255) NULL,
  status           ENUM('active','suspended','pending') NOT NULL DEFAULT 'active',
  last_login_at    DATETIME NULL,
  email_verified_at DATETIME NULL,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES roles(id) ON DELETE RESTRICT,
  KEY idx_users_role_status (role_id, status),
  KEY idx_users_name (last_name, first_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS student_profiles (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id         INT UNSIGNED NOT NULL UNIQUE,
  student_id      VARCHAR(40) NOT NULL UNIQUE,
  date_of_birth   DATE NULL,
  gender          ENUM('male','female','other') NULL,
  address         VARCHAR(255) NULL,
  city            VARCHAR(100) NULL,
  country         VARCHAR(100) NULL DEFAULT 'Uganda',
  nationality     VARCHAR(100) NULL,
  guardian_name   VARCHAR(120) NULL,
  guardian_phone  VARCHAR(30) NULL,
  education_level VARCHAR(100) NULL,
  bio             TEXT NULL,
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_student_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS instructor_profiles (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id          INT UNSIGNED NOT NULL UNIQUE,
  employee_id      VARCHAR(40) NOT NULL UNIQUE,
  specialization   VARCHAR(150) NULL,
  qualifications   TEXT NULL,
  bio              TEXT NULL,
  years_experience TINYINT UNSIGNED NOT NULL DEFAULT 0,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_instructor_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS login_attempts (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  email        VARCHAR(150) NOT NULL,
  ip_address   VARCHAR(45) NOT NULL,
  attempts     TINYINT UNSIGNED NOT NULL DEFAULT 1,
  locked_until DATETIME NULL,
  last_attempt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_login_email_ip (email, ip_address)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Single-use password reset links. Only the SHA-256 hash of each token is stored.
CREATE TABLE IF NOT EXISTS password_resets (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id      INT UNSIGNED NOT NULL,
  token_hash   VARCHAR(64) NOT NULL UNIQUE,
  requested_by INT UNSIGNED NULL,
  ip_address   VARCHAR(45) NULL,
  expires_at   DATETIME NOT NULL,
  used_at      DATETIME NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_password_resets_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_password_resets_token (token_hash),
  KEY idx_password_resets_expiry (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Courses and learning content
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS course_categories (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(120) NOT NULL UNIQUE,
  slug        VARCHAR(120) NOT NULL UNIQUE,
  description TEXT NULL,
  icon        VARCHAR(60) NULL,
  image       VARCHAR(255) NULL,
  status      ENUM('active','inactive') NOT NULL DEFAULT 'active',
  sort_order  INT UNSIGNED NOT NULL DEFAULT 0,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS courses (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id      INT UNSIGNED NOT NULL,
  instructor_id    INT UNSIGNED NULL,
  code             VARCHAR(40) NOT NULL UNIQUE,
  title            VARCHAR(200) NOT NULL,
  slug             VARCHAR(220) NOT NULL UNIQUE,
  subtitle         VARCHAR(255) NULL,
  description      TEXT NULL,
  objectives       TEXT NULL,
  requirements     TEXT NULL,
  duration_hours   INT UNSIGNED NOT NULL DEFAULT 0,
  price            DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  old_price        DECIMAL(10,2) NULL,
  thumbnail        VARCHAR(255) NULL,
  level            ENUM('beginner','intermediate','advanced','all_levels') NOT NULL DEFAULT 'all_levels',
  language         VARCHAR(40) NULL DEFAULT 'English',
  max_students     INT UNSIGNED NULL,
  completion_rule  TINYINT UNSIGNED NOT NULL DEFAULT 80,
  status           ENUM('draft','published','archived') NOT NULL DEFAULT 'draft',
  featured         TINYINT(1) NOT NULL DEFAULT 0,
  rating           DECIMAL(3,2) NOT NULL DEFAULT 0.00,
  enrolled_count   INT UNSIGNED NOT NULL DEFAULT 0,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_courses_category FOREIGN KEY (category_id) REFERENCES course_categories(id) ON DELETE RESTRICT,
  CONSTRAINT fk_courses_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_courses_status_featured (status, featured),
  KEY idx_courses_category (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS course_instructors (
  course_id     INT UNSIGNED NOT NULL,
  instructor_id INT UNSIGNED NOT NULL,
  is_lead       TINYINT(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (course_id, instructor_id),
  CONSTRAINT fk_ci_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_ci_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS course_modules (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id   INT UNSIGNED NOT NULL,
  title       VARCHAR(200) NOT NULL,
  description TEXT NULL,
  sort_order  INT UNSIGNED NOT NULL DEFAULT 0,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_modules_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  KEY idx_modules_course_order (course_id, sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS lessons (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id       INT UNSIGNED NOT NULL,
  module_id       INT UNSIGNED NOT NULL,
  title           VARCHAR(200) NOT NULL,
  slug            VARCHAR(220) NOT NULL,
  description     TEXT NULL,
  content         LONGTEXT NULL,
  video_url       VARCHAR(500) NULL,
  video_file      VARCHAR(255) NULL,
  duration_minutes INT UNSIGNED NOT NULL DEFAULT 0,
  sort_order      INT UNSIGNED NOT NULL DEFAULT 0,
  is_preview      TINYINT(1) NOT NULL DEFAULT 0,
  status          ENUM('draft','published') NOT NULL DEFAULT 'published',
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_lessons_module FOREIGN KEY (module_id) REFERENCES course_modules(id) ON DELETE CASCADE,
  CONSTRAINT fk_lessons_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  KEY idx_lessons_course_order (course_id, module_id, sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS learning_materials (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  lesson_id     INT UNSIGNED NOT NULL,
  course_id     INT UNSIGNED NOT NULL,
  title         VARCHAR(200) NOT NULL,
  type          ENUM('pdf','ppt','audio','video','document','link') NOT NULL DEFAULT 'pdf',
  file_path     VARCHAR(255) NULL,
  external_url  VARCHAR(500) NULL,
  file_size     INT UNSIGNED NULL,
  mime_type     VARCHAR(120) NULL,
  downloadable  TINYINT(1) NOT NULL DEFAULT 1,
  sort_order    INT UNSIGNED NOT NULL DEFAULT 0,
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_materials_lesson FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE,
  CONSTRAINT fk_materials_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  KEY idx_materials_course (course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Enrollment and progress
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS enrollments (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id     INT UNSIGNED NOT NULL,
  course_id      INT UNSIGNED NOT NULL,
  status         ENUM('pending','active','completed','cancelled') NOT NULL DEFAULT 'pending',
  payment_status ENUM('not_required','pending','verified','refunded') NOT NULL DEFAULT 'pending',
  enrolled_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  approved_at    DATETIME NULL,
  approved_by    INT UNSIGNED NULL,
  completed_at   DATETIME NULL,
  progress_percent TINYINT UNSIGNED NOT NULL DEFAULT 0,
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_enroll_approver FOREIGN KEY (approved_by) REFERENCES users(id) ON DELETE SET NULL,
  UNIQUE KEY uq_enrollment (student_id, course_id),
  KEY idx_enroll_status (status),
  KEY idx_enroll_course (course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Admission letters (issued on enrollment, before payment verification)
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS admission_letters (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id        INT UNSIGNED NOT NULL,
  enrollment_id     INT UNSIGNED NOT NULL UNIQUE,
  course_id         INT UNSIGNED NOT NULL,
  letter_number     VARCHAR(60) NOT NULL UNIQUE,
  verification_code VARCHAR(80) NOT NULL UNIQUE,
  issued_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status            ENUM('issued','revoked') NOT NULL DEFAULT 'issued',
  created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_al_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_al_enrollment FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE CASCADE,
  CONSTRAINT fk_al_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  KEY idx_al_student_issued (student_id, issued_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS lesson_progress (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  enrollment_id   INT UNSIGNED NOT NULL,
  lesson_id       INT UNSIGNED NOT NULL,
  student_id      INT UNSIGNED NOT NULL,
  completed_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  time_spent_seconds INT UNSIGNED NOT NULL DEFAULT 0,
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_lp_enrollment FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE CASCADE,
  CONSTRAINT fk_lp_lesson FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE,
  CONSTRAINT fk_lp_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_lesson_progress (enrollment_id, lesson_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Assignments
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS assignments (
  id                 INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id          INT UNSIGNED NOT NULL,
  module_id          INT UNSIGNED NULL,
  instructor_id      INT UNSIGNED NULL,
  title              VARCHAR(200) NOT NULL,
  description        TEXT NULL,
  instructions       TEXT NULL,
  due_date           DATETIME NULL,
  max_score          DECIMAL(6,2) NOT NULL DEFAULT 100.00,
  allowed_extensions VARCHAR(255) NOT NULL DEFAULT 'pdf,doc,docx,jpg,png',
  max_file_size      INT UNSIGNED NOT NULL DEFAULT 15728640,
  allow_late         TINYINT(1) NOT NULL DEFAULT 0,
  status             ENUM('draft','published','closed') NOT NULL DEFAULT 'published',
  created_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_assign_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_assign_module FOREIGN KEY (module_id) REFERENCES course_modules(id) ON DELETE SET NULL,
  CONSTRAINT fk_assign_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_assign_course (course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS assignment_submissions (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  assignment_id INT UNSIGNED NOT NULL,
  student_id    INT UNSIGNED NOT NULL,
  enrollment_id INT UNSIGNED NULL,
  file_path     VARCHAR(255) NULL,
  comment       TEXT NULL,
  submitted_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status        ENUM('submitted','under_review','graded','returned') NOT NULL DEFAULT 'submitted',
  score         DECIMAL(6,2) NULL,
  feedback      TEXT NULL,
  graded_by     INT UNSIGNED NULL,
  graded_at     DATETIME NULL,
  attempts      TINYINT UNSIGNED NOT NULL DEFAULT 1,
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_as_assignment FOREIGN KEY (assignment_id) REFERENCES assignments(id) ON DELETE CASCADE,
  CONSTRAINT fk_as_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_as_enrollment FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE SET NULL,
  CONSTRAINT fk_as_grader FOREIGN KEY (graded_by) REFERENCES users(id) ON DELETE SET NULL,
  UNIQUE KEY uq_assignment_submission (assignment_id, student_id),
  KEY idx_as_status (status),
  KEY idx_as_student_status (student_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Quizzes
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS quizzes (
  id                  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id           INT UNSIGNED NOT NULL,
  instructor_id       INT UNSIGNED NULL,
  title               VARCHAR(200) NOT NULL,
  description         TEXT NULL,
  time_limit_minutes  INT UNSIGNED NOT NULL DEFAULT 30,
  pass_score          DECIMAL(6,2) NOT NULL DEFAULT 50.00,
  max_attempts        TINYINT UNSIGNED NOT NULL DEFAULT 2,
  randomize_questions TINYINT(1) NOT NULL DEFAULT 0,
  randomize_options   TINYINT(1) NOT NULL DEFAULT 0,
  show_results        TINYINT(1) NOT NULL DEFAULT 1,
  status              ENUM('draft','published','closed') NOT NULL DEFAULT 'published',
  due_date            DATETIME NULL,
  created_at          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_quiz_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_quiz_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS quiz_questions (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  quiz_id      INT UNSIGNED NOT NULL,
  type         ENUM('multiple_choice','true_false','short_answer','essay','matching') NOT NULL DEFAULT 'multiple_choice',
  question     TEXT NOT NULL,
  points       DECIMAL(6,2) NOT NULL DEFAULT 1.00,
  sort_order   INT UNSIGNED NOT NULL DEFAULT 0,
  explanation  TEXT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_qq_quiz FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS quiz_options (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  question_id INT UNSIGNED NOT NULL,
  option_text VARCHAR(500) NOT NULL,
  is_correct TINYINT(1) NOT NULL DEFAULT 0,
  match_value VARCHAR(100) NULL,
  sort_order INT UNSIGNED NOT NULL DEFAULT 0,
  CONSTRAINT fk_qo_question FOREIGN KEY (question_id) REFERENCES quiz_questions(id) ON DELETE CASCADE,
  KEY idx_qo_question (question_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS quiz_attempts (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  quiz_id      INT UNSIGNED NOT NULL,
  student_id   INT UNSIGNED NOT NULL,
  enrollment_id INT UNSIGNED NULL,
  started_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  submitted_at DATETIME NULL,
  score        DECIMAL(8,2) NULL,
  max_score    DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  status       ENUM('in_progress','submitted','graded') NOT NULL DEFAULT 'in_progress',
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_qa_quiz FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE,
  CONSTRAINT fk_qa_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_qa_enroll FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE SET NULL,
  KEY idx_qa_student_quiz (student_id, quiz_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS quiz_answers (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  attempt_id       INT UNSIGNED NOT NULL,
  question_id      INT UNSIGNED NOT NULL,
  selected_option_id INT UNSIGNED NULL,
  answer_text      TEXT NULL,
  is_correct       TINYINT(1) NULL,
  points_earned    DECIMAL(6,2) NOT NULL DEFAULT 0.00,
  graded_by        INT UNSIGNED NULL,
  graded_at        DATETIME NULL,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_qans_attempt FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id) ON DELETE CASCADE,
  CONSTRAINT fk_qans_question FOREIGN KEY (question_id) REFERENCES quiz_questions(id) ON DELETE CASCADE,
  CONSTRAINT fk_qans_option FOREIGN KEY (selected_option_id) REFERENCES quiz_options(id) ON DELETE SET NULL,
  CONSTRAINT fk_qans_grader FOREIGN KEY (graded_by) REFERENCES users(id) ON DELETE SET NULL,
  UNIQUE KEY uq_quiz_answer (attempt_id, question_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Examinations
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS examinations (
  id                    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id             INT UNSIGNED NOT NULL,
  instructor_id         INT UNSIGNED NULL,
  title                 VARCHAR(200) NOT NULL,
  description           TEXT NULL,
  instructions          TEXT NULL,
  duration_minutes      INT UNSIGNED NOT NULL DEFAULT 60,
  pass_score            DECIMAL(6,2) NOT NULL DEFAULT 50.00,
  max_score             DECIMAL(8,2) NOT NULL DEFAULT 100.00,
  max_attempts          TINYINT UNSIGNED NOT NULL DEFAULT 1,
  randomize_questions   TINYINT(1) NOT NULL DEFAULT 0,
  randomize_options     TINYINT(1) NOT NULL DEFAULT 0,
  prevent_duplicate     TINYINT(1) NOT NULL DEFAULT 1,
  auto_submit           TINYINT(1) NOT NULL DEFAULT 1,
  status                ENUM('draft','published','closed') NOT NULL DEFAULT 'published',
  scheduled_at          DATETIME NULL,
  created_at            DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at            DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_exam_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_exam_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_exam_course (course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS exam_questions (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  exam_id      INT UNSIGNED NOT NULL,
  type         ENUM('multiple_choice','true_false','short_answer','essay','matching') NOT NULL DEFAULT 'multiple_choice',
  question     TEXT NOT NULL,
  choices      TEXT NULL,
  correct_answer VARCHAR(500) NULL,
  matching_pairs TEXT NULL,
  points       DECIMAL(6,2) NOT NULL DEFAULT 1.00,
  sort_order   INT UNSIGNED NOT NULL DEFAULT 0,
  explanation  TEXT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_eq_exam FOREIGN KEY (exam_id) REFERENCES examinations(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS exam_attempts (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  exam_id         INT UNSIGNED NOT NULL,
  student_id      INT UNSIGNED NOT NULL,
  enrollment_id   INT UNSIGNED NULL,
  attempt_number  TINYINT UNSIGNED NOT NULL DEFAULT 1,
  started_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  submitted_at    DATETIME NULL,
  deadline_at     DATETIME NULL,
  auto_submitted  TINYINT(1) NOT NULL DEFAULT 0,
  score           DECIMAL(8,2) NULL,
  max_score       DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  status          ENUM('in_progress','submitted','graded','expired') NOT NULL DEFAULT 'in_progress',
  active_key      TINYINT(1) GENERATED ALWAYS AS (IF(status='in_progress',1,NULL)) STORED,
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_ea_exam FOREIGN KEY (exam_id) REFERENCES examinations(id) ON DELETE CASCADE,
  CONSTRAINT fk_ea_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_ea_enroll FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE SET NULL,
  UNIQUE KEY uq_exam_attempt_number (exam_id, student_id, attempt_number),
  UNIQUE KEY uq_exam_active_attempt (exam_id, student_id, active_key),
  KEY idx_ea_student_exam (student_id, exam_id),
  KEY idx_ea_student_submitted (student_id, submitted_at),
  KEY idx_ea_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS exam_answers (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  attempt_id    INT UNSIGNED NOT NULL,
  question_id   INT UNSIGNED NOT NULL,
  answer_text   TEXT NULL,
  selected_answer VARCHAR(500) NULL,
  is_correct    TINYINT(1) NULL,
  points_earned DECIMAL(6,2) NOT NULL DEFAULT 0.00,
  graded_by     INT UNSIGNED NULL,
  graded_at     DATETIME NULL,
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_eans_attempt FOREIGN KEY (attempt_id) REFERENCES exam_attempts(id) ON DELETE CASCADE,
  CONSTRAINT fk_eans_question FOREIGN KEY (question_id) REFERENCES exam_questions(id) ON DELETE CASCADE,
  CONSTRAINT fk_eans_grader FOREIGN KEY (graded_by) REFERENCES users(id) ON DELETE SET NULL,
  UNIQUE KEY uq_exam_answer (attempt_id, question_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Payments
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS payments (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id       INT UNSIGNED NOT NULL,
  enrollment_id    INT UNSIGNED NULL,
  course_id        INT UNSIGNED NULL,
  reference_number VARCHAR(100) NOT NULL UNIQUE,
  amount           DECIMAL(10,2) NOT NULL,
  method           ENUM('bank_transfer','mobile_money','cash','card','other') NOT NULL DEFAULT 'bank_transfer',
  payer_name       VARCHAR(150) NULL,
  payer_phone      VARCHAR(30) NULL,
  transaction_date DATETIME NULL,
  proof_file       VARCHAR(255) NULL,
  status           ENUM('pending','verified','rejected','refunded') NOT NULL DEFAULT 'pending',
  verified_by      INT UNSIGNED NULL,
  verified_at      DATETIME NULL,
  rejection_reason TEXT NULL,
  receipt_number   VARCHAR(100) NULL UNIQUE,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_pay_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_pay_enrollment FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE SET NULL,
  CONSTRAINT fk_pay_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL,
  CONSTRAINT fk_pay_verifier FOREIGN KEY (verified_by) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_pay_status (status),
  KEY idx_pay_student (student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS payment_transactions (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  payment_id       INT UNSIGNED NOT NULL,
  gateway          VARCHAR(60) NOT NULL DEFAULT 'manual',
  gateway_reference VARCHAR(150) NULL,
  event_type       VARCHAR(60) NULL,
  payload          TEXT NULL,
  status           VARCHAR(40) NULL,
  amount           DECIMAL(10,2) NULL,
  processed_at     DATETIME NULL,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_pt_payment FOREIGN KEY (payment_id) REFERENCES payments(id) ON DELETE CASCADE,
  KEY idx_pt_payment (payment_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Certificates
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS certificates (
  id                 INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id         INT UNSIGNED NOT NULL,
  course_id          INT UNSIGNED NOT NULL,
  enrollment_id      INT UNSIGNED NOT NULL UNIQUE,
  certificate_number VARCHAR(80) NOT NULL UNIQUE,
  verification_code  VARCHAR(80) NOT NULL UNIQUE,
  completion_date    DATE NOT NULL,
  issued_at          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  issued_by          INT UNSIGNED NULL,
  status             ENUM('active','revoked') NOT NULL DEFAULT 'active',
  revoked_at         DATETIME NULL,
  revoked_by         INT UNSIGNED NULL,
  revoke_reason      TEXT NULL,
  file_path          VARCHAR(255) NULL,
  created_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_cert_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_cert_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_cert_enrollment FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE CASCADE,
  CONSTRAINT fk_cert_issuer FOREIGN KEY (issued_by) REFERENCES users(id) ON DELETE SET NULL,
  CONSTRAINT fk_cert_revoker FOREIGN KEY (revoked_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS certificate_verifications (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  certificate_id INT UNSIGNED NULL,
  code_checked  VARCHAR(80) NULL,
  verifier_name VARCHAR(120) NULL,
  verifier_email VARCHAR(150) NULL,
  verifier_ip   VARCHAR(45) NULL,
  result        ENUM('valid','invalid','revoked') NOT NULL DEFAULT 'invalid',
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cv_certificate FOREIGN KEY (certificate_id) REFERENCES certificates(id) ON DELETE SET NULL,
  KEY idx_cv_result (result)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Communication
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS announcements (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  author_id    INT UNSIGNED NOT NULL,
  course_id    INT UNSIGNED NULL,
  title        VARCHAR(200) NOT NULL,
  content      TEXT NOT NULL,
  type         ENUM('general','course','system') NOT NULL DEFAULT 'general',
  audience     ENUM('all','students','instructors') NOT NULL DEFAULT 'all',
  published_at DATETIME NULL,
  status       ENUM('draft','published') NOT NULL DEFAULT 'published',
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_ann_author FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_ann_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
  KEY idx_ann_status (status, published_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

CREATE TABLE IF NOT EXISTS messages (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  thread_id   INT UNSIGNED NULL,
  sender_id   INT UNSIGNED NOT NULL,
  receiver_id INT UNSIGNED NOT NULL,
  course_id   INT UNSIGNED NULL,
  subject     VARCHAR(200) NOT NULL,
  body        TEXT NOT NULL,
  attachment  VARCHAR(255) NULL,
  attachment_name VARCHAR(255) NULL,
  attachment_size INT UNSIGNED NULL,
  attachment_mime VARCHAR(100) NULL,
  is_read     TINYINT(1) NOT NULL DEFAULT 0,
  read_at     DATETIME NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_msg_sender FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_msg_receiver FOREIGN KEY (receiver_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_msg_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL,
  CONSTRAINT fk_msg_thread FOREIGN KEY (thread_id) REFERENCES message_threads(id) ON DELETE CASCADE,
  KEY idx_msg_receiver_read (receiver_id, is_read),
  KEY idx_msg_thread (thread_id, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS notifications (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id    INT UNSIGNED NOT NULL,
  title      VARCHAR(200) NOT NULL,
  body       TEXT NULL,
  type       VARCHAR(40) NOT NULL DEFAULT 'info',
  link       VARCHAR(255) NULL,
  is_read    TINYINT(1) NOT NULL DEFAULT 0,
  read_at    DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_notif_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  KEY idx_notif_user_read (user_id, is_read)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- Live classroom (WebRTC signalling + instructor recording)
-- ---------------------------------------------------------------------------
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

-- Live classroom chat: persistent per-session transcript, delivered through
-- the existing classroom poll so no WebSocket server is required.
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

-- ---------------------------------------------------------------------------
-- System
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS contact_inquiries (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(120) NOT NULL,
  email      VARCHAR(150) NOT NULL,
  phone      VARCHAR(30) NULL,
  subject    VARCHAR(200) NOT NULL,
  message    TEXT NOT NULL,
  status     ENUM('new','contacted','closed') NOT NULL DEFAULT 'new',
  handled_by INT UNSIGNED NULL,
  replied_at DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_inquiry_handler FOREIGN KEY (handled_by) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_inquiry_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS activity_logs (
  id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id     INT UNSIGNED NULL,
  action      VARCHAR(100) NOT NULL,
  module      VARCHAR(60) NOT NULL,
  description TEXT NULL,
  severity    ENUM('info','warning','error') NOT NULL DEFAULT 'info',
  ip_address  VARCHAR(45) NULL,
  user_agent  VARCHAR(255) NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_log_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  KEY idx_logs_created (created_at),
  KEY idx_logs_user (user_id),
  KEY idx_logs_module_created (module, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS academy_settings (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `key`      VARCHAR(100) NOT NULL UNIQUE,
  `value`    TEXT NULL,
  `group`    VARCHAR(60) NOT NULL DEFAULT 'general',
  type       VARCHAR(30) NOT NULL DEFAULT 'text',
  label      VARCHAR(150) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;
