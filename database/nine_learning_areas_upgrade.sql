-- YCBN Career & Leadership Academy — nine learning areas upgrade
-- Run once on an existing installation to add the ninth area and update the readiness quiz.
-- Safe to re-run: every insert uses ON DUPLICATE KEY UPDATE / INSERT IGNORE.

-- Ninth learning area ---------------------------------------------------------
INSERT INTO course_categories (id, name, slug, description, icon, sort_order)
VALUES (18, 'Personal Branding & Professional Networking', 'personal-branding-professional-networking', 'Building a clear personal brand, an online presence and the professional relationships that support your next step.', 'user', 9)
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  slug = VALUES(slug),
  description = VALUES(description),
  icon = VALUES(icon),
  sort_order = VALUES(sort_order),
  status = 'active';

-- Programme for the ninth area ------------------------------------------------
INSERT INTO courses (id, category_id, instructor_id, code, title, slug, subtitle, description, objectives, requirements, duration_hours, price, level, language, max_students, status, featured, rating, enrolled_count)
VALUES (10, 18, 3, 'YCBN-PBN', 'Personal Branding & Professional Networking', 'personal-branding-professional-networking', '13 Dec 2026 – 31 Jan 2027 · holiday intake', 'Building a clear personal brand, an online presence and the professional relationships that support your next step.', 'Define your strengths and the story you tell; Build a professional online presence; Start and grow useful professional relationships', 'No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.', 6, 50000.00, 'all_levels', 'English', 500, 'published', 0, 0.00, 0)
ON DUPLICATE KEY UPDATE
  title = VALUES(title),
  slug = VALUES(slug),
  subtitle = VALUES(subtitle),
  description = VALUES(description),
  objectives = VALUES(objectives),
  category_id = VALUES(category_id),
  status = VALUES(status);

INSERT IGNORE INTO course_instructors (course_id, instructor_id, is_lead) VALUES (10, 3, 1);

-- Modules ---------------------------------------------------------------------
INSERT INTO course_modules (id, course_id, title, sort_order)
VALUES (17, 1, 'Personal Branding & Professional Networking', 9)
ON DUPLICATE KEY UPDATE title = VALUES(title), sort_order = VALUES(sort_order);

INSERT INTO course_modules (id, course_id, title, sort_order)
VALUES (18, 10, 'Personal Branding & Professional Networking', 1)
ON DUPLICATE KEY UPDATE title = VALUES(title), sort_order = VALUES(sort_order);

-- Lessons in the Academy overview --------------------------------------------
INSERT INTO lessons (id, course_id, module_id, title, slug, description, duration_minutes, sort_order, is_preview)
VALUES
 (70, 1, 17, 'Building your personal brand', 'building-your-personal-brand', 'Identify your strengths and shape the story you tell about your work.', 40, 1, 0),
 (71, 1, 17, 'A professional presence online', 'a-professional-presence-online', 'Create a clear profile and share your work with confidence.', 40, 2, 0),
 (72, 1, 17, 'Networking that works', 'networking-that-works', 'Start and grow relationships that support your goals.', 40, 3, 0)
ON DUPLICATE KEY UPDATE
  title = VALUES(title),
  slug = VALUES(slug),
  description = VALUES(description),
  module_id = VALUES(module_id),
  sort_order = VALUES(sort_order);

-- Lessons in the ninth area programme ----------------------------------------
INSERT INTO lessons (id, course_id, module_id, title, slug, description, duration_minutes, sort_order, is_preview)
VALUES
 (73, 10, 18, 'Building your personal brand', 'building-your-personal-brand-area', 'Identify your strengths and shape the story you tell about your work.', 40, 1, 0),
 (74, 10, 18, 'A professional presence online', 'a-professional-presence-online-area', 'Create a clear profile and share your work with confidence.', 40, 2, 0),
 (75, 10, 18, 'Networking that works', 'networking-that-works-area', 'Start and grow relationships that support your goals.', 40, 3, 0)
ON DUPLICATE KEY UPDATE
  title = VALUES(title),
  slug = VALUES(slug),
  description = VALUES(description),
  module_id = VALUES(module_id),
  sort_order = VALUES(sort_order);

-- Readiness quiz now recognises nine areas -----------------------------------
UPDATE exam_questions
SET choices = 'Seven|Eight|Nine|Ten', correct_answer = 'Nine'
WHERE id = 1;

UPDATE exam_answers
SET selected_answer = 'Nine'
WHERE attempt_id = 1 AND question_id = 1 AND selected_answer = 'Eight';
