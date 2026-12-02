-- ============================================================================
-- Concurrency hardening for existing installations
-- Apply once to a database created from an older schema.sql.
-- Fresh installations already contain these constraints in schema.sql.
-- ============================================================================

-- One throttle row per email/IP pair.
DELETE la FROM login_attempts la
JOIN (
    SELECT email, ip_address, MIN(id) AS keep_id
    FROM login_attempts
    GROUP BY email, ip_address
    HAVING COUNT(*) > 1
) d ON d.email = la.email AND d.ip_address = la.ip_address
WHERE la.id > d.keep_id;

ALTER TABLE login_attempts
    DROP INDEX idx_login_email_ip,
    ADD UNIQUE KEY uq_login_email_ip (email, ip_address);

-- Never leave more than one active attempt for the same student and exam.
UPDATE exam_attempts ea
JOIN (
    SELECT exam_id, student_id, MAX(id) AS keep_id
    FROM exam_attempts
    WHERE status = 'in_progress'
    GROUP BY exam_id, student_id
    HAVING COUNT(*) > 1
) d ON d.exam_id = ea.exam_id AND d.student_id = ea.student_id
SET ea.status = 'expired'
WHERE ea.id < d.keep_id;

ALTER TABLE exam_attempts
    ADD COLUMN active_key TINYINT(1) GENERATED ALWAYS AS (IF(status='in_progress',1,NULL)) STORED,
    ADD UNIQUE KEY uq_exam_attempt_number (exam_id, student_id, attempt_number),
    ADD UNIQUE KEY uq_exam_active_attempt (exam_id, student_id, active_key),
    ADD KEY idx_ea_student_submitted (student_id, submitted_at);

ALTER TABLE assignment_submissions
    ADD KEY idx_as_student_status (student_id, status);

ALTER TABLE activity_logs
    ADD KEY idx_logs_module_created (module, created_at);
