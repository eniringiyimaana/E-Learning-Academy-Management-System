-- ============================================================================
-- YCBN Career & Leadership Academy — admission letters upgrade
-- Run once on installations created before admission letters were added.
-- Safe to run more than once.
-- ============================================================================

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

-- Backfill letters for every existing enrollment, including pending payments.
INSERT INTO admission_letters
  (student_id, enrollment_id, course_id, letter_number, verification_code, issued_at, status)
SELECT
  e.student_id,
  e.id,
  e.course_id,
  CONCAT('YCBN-ADM-', YEAR(COALESCE(e.enrolled_at, NOW())), '-', LPAD(e.id, 4, '0')),
  CONCAT('ADM-', UPPER(SHA1(CONCAT('admission-', e.id, '-', e.student_id, '-', e.course_id)))),
  COALESCE(e.enrolled_at, NOW()),
  'issued'
FROM enrollments e
WHERE NOT EXISTS (
  SELECT 1 FROM admission_letters al WHERE al.enrollment_id = e.id
);
