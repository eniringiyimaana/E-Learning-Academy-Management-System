-- ============================================================================
-- YCBN Career & Leadership Academy — seed data (demo content, editable in the dashboard)
-- Ongoing Academy programmes with nine learning areas; current intake details are editable in the dashboard
-- Password for all demo accounts: see README.md
-- ============================================================================

-- Roles ---------------------------------------------------------------------
INSERT INTO roles (id, name, slug, description) VALUES
 (1,'Super Administrator','super_admin','Complete control of the platform'),
 (2,'Administrator','admin','Day-to-day Academy management'),
 (3,'Instructor','instructor','Teaching, assessment and learner support'),
 (4,'Student','student','Learner access to enrolled programmes');

-- Permissions ----------------------------------------------------------------
INSERT INTO permissions (id, name, slug, module) VALUES
 (1,'View users','users.view','users'), (2,'Create users','users.create','users'),
 (3,'Edit users','users.edit','users'), (4,'Delete users','users.delete','users'),
 (5,'View courses','courses.view','courses'), (6,'Create courses','courses.create','courses'),
 (7,'Edit courses','courses.edit','courses'), (8,'Delete courses','courses.delete','courses'),
 (9,'Manage lessons','lessons.manage','lessons'), (10,'Manage assignments','assignments.manage','assignments'),
 (11,'Manage examinations','exams.manage','exams'), (12,'Manage enrollments','enrollments.manage','enrollments'),
 (13,'View payments','payments.view','payments'), (14,'Verify payments','payments.verify','payments'),
 (15,'Issue certificates','certificates.issue','certificates'),
 (16,'Revoke certificates','certificates.revoke','certificates'),
 (17,'Manage announcements','announcements.manage','communication'),
 (18,'View messages','messages.view','communication'),
 (19,'View reports','reports.view','reports'), (20,'Export reports','reports.export','reports'),
 (21,'Manage settings','settings.manage','system'), (22,'View activity logs','logs.view','system'),
 (23,'Manage categories','categories.manage','courses'),
 (24,'Grade submissions','submissions.grade','assignments'),
 (25,'Manage materials','materials.manage','lessons'),
 (26,'View student progress','progress.view','students'),
 (27,'Manage website content','content.manage','system'),
 (28,'Manage permissions','permissions.manage','system');

INSERT INTO role_permissions (role_id, permission_id) SELECT 1, id FROM permissions;
INSERT INTO role_permissions (role_id, permission_id) SELECT 2, id FROM permissions WHERE id NOT IN (4,16,28);
INSERT INTO role_permissions (role_id, permission_id) SELECT 3, id FROM permissions WHERE id IN (5,9,10,11,17,18,21,24,25,26);
INSERT INTO role_permissions (role_id, permission_id) SELECT 4, id FROM permissions WHERE id IN (18);

-- Users ---------------------------------------------------------------------
-- Password hashes: Admin@123 (id 1-2), Instructor@123 (id 3-5), Student@123 (id 6-13)
INSERT INTO users (id, role_id, first_name, last_name, email, phone, password_hash, status, email_verified_at, last_login_at) VALUES
 (1,1,'Grace','Nakato','admin@ycbn.org','+256756173796','$2y$10$jsHHgjdGhusNGEosrBd97uQ1mUEiu11WNGIcvET/BPdVsXFek/I0W','active',NOW(),NOW()),
 (2,2,'Daniel','Kizza','operations@ycbn.org','+256760315494','$2y$10$jsHHgjdGhusNGEosrBd97uQ1mUEiu11WNGIcvET/BPdVsXFek/I0W','active',NOW(),NOW()),
 (3,3,'Sarah','Wanjiku','sarah.wanjiku@ycbn.org','+256756173796','$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu','active',NOW(),NOW()),
 (4,3,'Peter','Mugisha','peter.mugisha@ycbn.org','+256700200004','$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu','active',NOW(),NOW()),
 (5,3,'Aisha','Ninsiima','aisha.ninsiima@ycbn.org','+256700200005','$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu','active',NOW(),NOW()),
 (6,4,'Brian','Okello','brian.okello@ycbn.org','+256700300006','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (7,4,'Ruth','Achieng','ruth.achieng@ycbn.org','+256700300007','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (8,4,'Emmanuel','Tumusiime','emmanuel.t@ycbn.org','+256700300008','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (9,4,'Faith','Nakimuli','faith.nakimuli@ycbn.org','+256700300009','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (10,4,'David','Ssempa','david.ssempa@ycbn.org','+256700300010','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (11,4,'Joyce','Alupo','joyce.alupo@ycbn.org','+256700300011','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (12,4,'Patrick','Mwesigwa','patrick.m@ycbn.org','+256700300012','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (13,4,'Lydia','Kabuye','lydia.kabuye@ycbn.org','+256700300013','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (14,4,'Moses','Byaruhanga','moses.byaruhanga@ycbn.org','+256700300014','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (15,4,'Rebecca','Aanyu','rebecca.aanyu@ycbn.org','+256700300015','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (16,4,'Isaac','Mutebi','isaac.mutebi@ycbn.org','+256700300016','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (17,4,'Judith','Kemigisa','judith.kemigisa@ycbn.org','+256700300017','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (18,4,'Brian','Mugisha','brian.mugisha@ycbn.org','+256700300018','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (19,4,'Doreen','Nakato','doreen.nakato@ycbn.org','+256700300019','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (20,4,'Samuel','Okwir','samuel.okwir@ycbn.org','+256700300020','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (21,4,'Alice','Atim','alice.atim@ycbn.org','+256700300021','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (22,4,'Robert','Ssekitoleko','robert.ssekitoleko@ycbn.org','+256700300022','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW()),
 (23,4,'Sarah','Nabirye','sarah.nabirye@ycbn.org','+256700300023','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa','active',NOW(),NOW());

INSERT INTO student_profiles (user_id, student_id, city, country, education_level) VALUES
 (6,'YCBN-ST-2026-006','Kampala','Uganda','School leaver'),
 (7,'YCBN-ST-2026-007','Nairobi','Kenya','Graduate'),
 (8,'YCBN-ST-2026-008','Kigali','Rwanda','Working professional'),
 (9,'YCBN-ST-2026-009','Kampala','Uganda','High school'),
 (10,'YCBN-ST-2026-010','Mbarara','Uganda','Graduate'),
 (11,'YCBN-ST-2026-011','Jinja','Uganda','Certificate'),
 (12,'YCBN-ST-2026-012','Kampala','Uganda','Bachelor Degree'),
 (13,'YCBN-ST-2026-013','Dar es Salaam','Tanzania','Diploma'),
 (14,'YCBN-ST-2026-014','Kampala','Uganda','Graduate'),
 (15,'YCBN-ST-2026-015','Gulu','Uganda','High school'),
 (16,'YCBN-ST-2026-016','Kampala','Uganda','Working professional'),
 (17,'YCBN-ST-2026-017','Mbarara','Uganda','Diploma'),
 (18,'YCBN-ST-2026-018','Kampala','Uganda','Graduate'),
 (19,'YCBN-ST-2026-019','Jinja','Uganda','School leaver'),
 (20,'YCBN-ST-2026-020','Kigali','Rwanda','Bachelor Degree'),
 (21,'YCBN-ST-2026-021','Lira','Uganda','Certificate'),
 (22,'YCBN-ST-2026-022','Kampala','Uganda','Working professional'),
 (23,'YCBN-ST-2026-023','Nairobi','Kenya','Graduate');

INSERT INTO instructor_profiles (user_id, employee_id, specialization, qualifications, years_experience) VALUES
 (3,'YCBN-EMP-001','Leadership & Personal Development','MA Counselling Psychology, Certified Career Coach',12),
 (4,'YCBN-EMP-002','AI & Digital Skills','MSc Information Systems, Google Certified Trainer',9),
 (5,'YCBN-EMP-003','Career Development','MA Education, Former Admissions Officer',8);

-- Categories -----------------------------------------------------------------
-- The nine learning areas of the Academy. These are the only categories.
INSERT INTO course_categories (id, name, slug, description, icon, sort_order) VALUES
 (1,'Leadership & Personal Development','leadership-personal-development','Self-awareness, goal setting, decision-making and leading others with integrity — the foundation area of the Academy.','users',1),
 (11,'AI & Digital Skills','ai-digital-skills','Practical AI and computer skills for study, work and business, from everyday office tools to emerging AI assistants.','briefcase',2),
 (12,'Financial Literacy & Entrepreneurship','financial-literacy-entrepreneurship','Budgeting, saving, managing money and turning a small idea into a viable business.','coins',3),
 (13,'Communication & Public Speaking','communication-public-speaking','Speaking clearly and confidently in public, writing well and putting your point across to any audience.','megaphone',4),
 (14,'Career Development','career-development','Choosing a career path and getting there — self-assessment, university and course choices, scholarship applications, CVs, interviews and workplace readiness.','route',5),
 (15,'Digital Citizenship & Online Safety','digital-citizenship-online-safety','Using the internet responsibly and safely: privacy, digital footprints, online scams, misinformation and respectful conduct online.','shield',6),
 (16,'Civic Education & Social Responsibility','civic-education-social-responsibility','Understanding your rights and duties, how communities and government work, and how to take part and serve responsibly.','globe',7),
 (17,'Climate Action & Job Creation','climate-action-job-creation','Understanding climate change and building green skills, sustainable livelihoods and enterprises that create jobs.','leaf',8),
 (18,'Personal Branding & Professional Networking','personal-branding-professional-networking','Building a clear personal brand, an online presence and the professional relationships that support your next step.','user',9);

-- Courses --------------------------------------------------------------------
-- The Academy overview course plus one published programme per learning area.
-- Every programme costs UGX 50,000 and runs live online.
INSERT INTO courses (id,category_id,instructor_id,code,title,slug,subtitle,description,objectives,requirements,duration_hours,price,old_price,level,language,max_students,status,featured,rating,enrolled_count) VALUES
 ('1','1','3','YCBN-CLA','YCBN Career & Leadership Academy','ycbn-career-leadership-academy','13 Dec 2026 – 31 Jan 2027 · holiday intake','Ongoing programmes from Youth Capacity Building Network covering nine learning areas — leadership and personal development, AI and digital skills, financial literacy and entrepreneurship, communication and public speaking, career development, digital citizenship and online safety, civic education and social responsibility, climate action and job creation, and personal branding and professional networking. Open to youth and students, with holiday intakes and live online sessions, and a YCBN certificate on completion.','Develop self-awareness, goals and leadership with integrity; Use AI and practical computer skills confidently; Budget, save and build a small enterprise; Speak and write clearly in public; Plan a career path and a strong university or scholarship application; Stay safe and responsible online; Understand civic rights, duties and social responsibility; Build green skills and climate-smart livelihoods; Build a personal brand and a professional network that supports your next step','No enrolment, qualification, employer or age requirement. Time to attend the live online sessions in your intake, and a phone, tablet or computer with an internet connection.','48','50000.00',NULL,'all_levels','English','500','published','1','4.90','30'),
 ('2','1','3','YCBN-LPD','Leadership & Personal Development','leadership-personal-development','13 Dec 2026 – 31 Jan 2027 · holiday intake','Self-awareness, goal setting, decision-making and leading others with integrity — the foundation area of the Academy.','Know your strengths and values; Set goals you can actually achieve; Lead yourself and others with integrity','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('3','11','4','YCBN-AID','AI & Digital Skills','ai-digital-skills','13 Dec 2026 – 31 Jan 2027 · holiday intake','Practical AI and computer skills for study, work and business, from everyday office tools to emerging AI assistants.','Use AI tools effectively; Strengthen computer and spreadsheet skills; Work safely and ethically online','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('4','12','5','YCBN-FLE','Financial Literacy & Entrepreneurship','financial-literacy-entrepreneurship','13 Dec 2026 – 31 Jan 2027 · holiday intake','Budgeting, saving, managing money and turning a small idea into a viable business.','Build and follow a personal budget; Understand credit and mobile money; Test and cost a small business idea','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('5','13','3','YCBN-CPS','Communication & Public Speaking','communication-public-speaking','13 Dec 2026 – 31 Jan 2027 · holiday intake','Speaking clearly and confidently in public, writing well and putting your point across to any audience.','Structure and deliver a short talk; Handle nerves and questions; Write clear emails, applications and reports','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('6','14','5','YCBN-CD','Career Development','career-development','13 Dec 2026 – 31 Jan 2027 · holiday intake','Choosing a career path and getting there — self-assessment, university and course choices, scholarship applications, CVs, interviews and workplace readiness.','Map your strengths to career options; Build a strong university or scholarship application; Prepare a CV and interview confidently','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('7','15','4','YCBN-DCO','Digital Citizenship & Online Safety','digital-citizenship-online-safety','13 Dec 2026 – 31 Jan 2027 · holiday intake','Using the internet responsibly and safely: privacy, digital footprints, online scams, misinformation and respectful conduct online.','Understand and manage your digital footprint; Recognise scams and protect accounts; Check information before sharing','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('8','16','3','YCBN-CES','Civic Education & Social Responsibility','civic-education-social-responsibility','13 Dec 2026 – 31 Jan 2027 · holiday intake','Understanding your rights and duties, how communities and government work, and how to take part and serve responsibly.','Know your rights and duties; Understand local government and participation; Take part in community service','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('9','17','5','YCBN-CAJ','Climate Action & Job Creation','climate-action-job-creation','13 Dec 2026 – 31 Jan 2027 · holiday intake','Understanding climate change and building green skills, sustainable livelihoods and enterprises that create jobs.','Explain climate change locally; Apply green skills and sustainable practices; Plan a climate-smart enterprise','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0'),
 ('10','18','3','YCBN-PBN','Personal Branding & Professional Networking','personal-branding-professional-networking','13 Dec 2026 – 31 Jan 2027 · holiday intake','Building a clear personal brand, an online presence and the professional relationships that support your next step.','Define your strengths and the story you tell; Build a professional online presence; Start and grow useful professional relationships','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.','6','50000.00',NULL,'all_levels','English','500','published','0','0.00','0');

INSERT INTO course_instructors (course_id, instructor_id, is_lead) VALUES
 (1,3,1),(1,4,0),(1,5,0),(2,3,1),(3,4,1),(4,5,1),(5,3,1),(6,5,1),(7,4,1),(8,3,1),(9,5,1),(10,3,1);

-- Modules --------------------------------------------------------------------
-- Course 1 holds the nine overview modules; courses 2-10 each hold their own module.
INSERT INTO course_modules (id,course_id,title,sort_order) VALUES
 (1,1,'Leadership & Personal Development',1),
 (2,1,'AI & Digital Skills',2),
 (3,1,'Financial Literacy & Entrepreneurship',3),
 (4,1,'Communication & Public Speaking',4),
 (5,1,'Career Development',5),
 (6,1,'Digital Citizenship & Online Safety',6),
 (7,1,'Civic Education & Social Responsibility',7),
 (8,1,'Climate Action & Job Creation',8),
 (17,1,'Personal Branding & Professional Networking',9),
 (9,2,'Leadership & Personal Development',1),
 (10,3,'AI & Digital Skills',1),
 (11,4,'Financial Literacy & Entrepreneurship',1),
 (12,5,'Communication & Public Speaking',1),
 (13,6,'Career Development',1),
 (14,7,'Digital Citizenship & Online Safety',1),
 (15,8,'Civic Education & Social Responsibility',1),
 (16,9,'Climate Action & Job Creation',1),
 (18,10,'Personal Branding & Professional Networking',1);

-- Lessons --------------------------------------------------------------------
INSERT INTO lessons (id, course_id, module_id, title, slug, description, video_url, duration_minutes, sort_order, is_preview) VALUES
 (1,1,1,'Understanding yourself','understanding-yourself','Identify your strengths, values and the habits that hold you back.',NULL,40,1,1),
 (2,1,1,'Setting goals that stick','setting-goals-that-stick','Turn ambition into goals you can actually work towards.',NULL,40,2,0),
 (3,1,1,'Leading yourself and others','leading-yourself-and-others','Self-discipline, decision-making and leading with integrity.',NULL,40,3,0),
 (4,1,2,'AI basics for study and work','ai-basics-for-study-and-work','What AI tools can and cannot do, and how to use them well.',NULL,40,1,0),
 (5,1,2,'Practical computer skills','practical-computer-skills','Documents, spreadsheets and confident online collaboration.',NULL,40,2,0),
 (6,1,2,'Using AI responsibly','using-ai-responsibly','Privacy, accuracy and ethical use of AI tools.',NULL,40,3,0),
 (7,1,3,'Budgeting and saving','budgeting-and-saving','Track what comes in, control what goes out and build a buffer.',NULL,40,1,0),
 (8,1,3,'Understanding credit and mobile money','understanding-credit-and-mobile-money','Loans, interest, mobile money and avoiding debt traps.',NULL,40,2,0),
 (9,1,3,'From idea to enterprise','from-idea-to-enterprise','Test a business idea, cost it and take the first step.',NULL,40,3,0),
 (10,1,4,'Speaking clearly and confidently','speaking-clearly-and-confidently','Prepare, structure and deliver a short talk.',NULL,40,1,0),
 (11,1,4,'Presenting to an audience','presenting-to-an-audience','Handle nerves, questions and difficult audiences.',NULL,40,2,0),
 (12,1,4,'Writing that gets read','writing-that-gets-read','Clear emails, applications and reports.',NULL,40,3,0),
 (13,1,5,'Knowing your career options','knowing-your-career-options','Map your interests and strengths to real pathways.',NULL,40,1,0),
 (14,1,5,'University, courses and scholarships','university-courses-and-scholarships','Compare institutions and courses, and build a strong application.',NULL,40,2,0),
 (15,1,5,'CVs, interviews and workplace readiness','cvs-interviews-and-workplace-readiness','Present yourself well and start work confidently.',NULL,40,3,0),
 (16,1,6,'Your digital footprint','your-digital-footprint','Understand what you leave online and who can see it.',NULL,40,1,0),
 (17,1,6,'Scams, privacy and passwords','scams-privacy-and-passwords','Recognise fraud and protect your accounts and money.',NULL,40,2,0),
 (18,1,6,'Misinformation and respectful conduct','misinformation-and-respectful-conduct','Check what you share and behave well online.',NULL,40,3,0),
 (19,1,7,'Rights, duties and the law','rights-duties-and-the-law','What you are entitled to and what you owe others.',NULL,40,1,0),
 (20,1,7,'How communities and government work','how-communities-and-government-work','Local structures, participation and accountability.',NULL,40,2,0),
 (21,1,7,'Volunteering and community service','volunteering-and-community-service','Turn responsibility into practical service.',NULL,40,3,0),
 (22,1,8,'Climate change and your community','climate-change-and-your-community','What is changing locally and why it matters.',NULL,40,1,0),
 (23,1,8,'Green skills and sustainable livelihoods','green-skills-and-sustainable-livelihoods','Skills and practices that cut waste and cost.',NULL,40,2,0),
 (24,1,8,'Building a green enterprise','building-a-green-enterprise','Plan a venture that creates jobs and respects the environment.',NULL,40,3,0),
 (70,1,17,'Building your personal brand','building-your-personal-brand','Identify your strengths and shape the story you tell about your work.',NULL,40,1,0),
 (71,1,17,'A professional presence online','a-professional-presence-online','Create a clear profile and share your work with confidence.',NULL,40,2,0),
 (72,1,17,'Networking that works','networking-that-works','Start and grow relationships that support your goals.',NULL,40,3,0);

-- Area course lessons ---------------------------------------------------------
INSERT INTO lessons (id,course_id,module_id,title,slug,description,video_url,duration_minutes,sort_order,is_preview) VALUES
 ('25','2','9','Understanding yourself','understanding-yourself-area','Identify your strengths, values and the habits that hold you back.',NULL,'40','1','1'),
 ('26','2','9','Setting goals that stick','setting-goals-that-stick-area','Turn ambition into goals you can actually work towards.',NULL,'40','2','0'),
 ('27','2','9','Leading yourself and others','leading-yourself-and-others-area','Self-discipline, decision-making and leading with integrity.',NULL,'40','3','0'),
 ('31','3','10','AI basics for study and work','ai-basics-for-study-and-work-area','What AI tools can and cannot do, and how to use them well.',NULL,'40','1','0'),
 ('32','3','10','Practical computer skills','practical-computer-skills-area','Documents, spreadsheets and confident online collaboration.',NULL,'40','2','0'),
 ('33','3','10','Using AI responsibly','using-ai-responsibly-area','Privacy, accuracy and ethical use of AI tools.',NULL,'40','3','0'),
 ('37','4','11','Budgeting and saving','budgeting-and-saving-area','Track what comes in, control what goes out and build a buffer.',NULL,'40','1','0'),
 ('38','4','11','Understanding credit and mobile money','understanding-credit-and-mobile-money-area','Loans, interest, mobile money and avoiding debt traps.',NULL,'40','2','0'),
 ('39','4','11','From idea to enterprise','from-idea-to-enterprise-area','Test a business idea, cost it and take the first step.',NULL,'40','3','0'),
 ('43','5','12','Speaking clearly and confidently','speaking-clearly-and-confidently-area','Prepare, structure and deliver a short talk.',NULL,'40','1','0'),
 ('44','5','12','Presenting to an audience','presenting-to-an-audience-area','Handle nerves, questions and difficult audiences.',NULL,'40','2','0'),
 ('45','5','12','Writing that gets read','writing-that-gets-read-area','Clear emails, applications and reports.',NULL,'40','3','0'),
 ('49','6','13','Knowing your career options','knowing-your-career-options-area','Map your interests and strengths to real pathways.',NULL,'40','1','0'),
 ('50','6','13','University, courses and scholarships','university-courses-and-scholarships-area','Compare institutions and courses, and build a strong application.',NULL,'40','2','0'),
 ('51','6','13','CVs, interviews and workplace readiness','cvs-interviews-and-workplace-readiness-area','Present yourself well and start work confidently.',NULL,'40','3','0'),
 ('55','7','14','Your digital footprint','your-digital-footprint-area','Understand what you leave online and who can see it.',NULL,'40','1','0'),
 ('56','7','14','Scams, privacy and passwords','scams-privacy-and-passwords-area','Recognise fraud and protect your accounts and money.',NULL,'40','2','0'),
 ('57','7','14','Misinformation and respectful conduct','misinformation-and-respectful-conduct-area','Check what you share and behave well online.',NULL,'40','3','0'),
 ('61','8','15','Rights, duties and the law','rights-duties-and-the-law-area','What you are entitled to and what you owe others.',NULL,'40','1','0'),
 ('62','8','15','How communities and government work','how-communities-and-government-work-area','Local structures, participation and accountability.',NULL,'40','2','0'),
 ('63','8','15','Volunteering and community service','volunteering-and-community-service-area','Turn responsibility into practical service.',NULL,'40','3','0'),
 ('67','9','16','Climate change and your community','climate-change-and-your-community-area','What is changing locally and why it matters.',NULL,'40','1','0'),
 ('68','9','16','Green skills and sustainable livelihoods','green-skills-and-sustainable-livelihoods-area','Skills and practices that cut waste and cost.',NULL,'40','2','0'),
 ('69','9','16','Building a green enterprise','building-a-green-enterprise-area','Plan a venture that creates jobs and respects the environment.',NULL,'40','3','0'),
 ('73','10','18','Building your personal brand','building-your-personal-brand-area','Identify your strengths and shape the story you tell about your work.',NULL,'40','1','0'),
 ('74','10','18','A professional presence online','a-professional-presence-online-area','Create a clear profile and share your work with confidence.',NULL,'40','2','0'),
 ('75','10','18','Networking that works','networking-that-works-area','Start and grow relationships that support your goals.',NULL,'40','3','0');

-- Learning materials ---------------------------------------------------------
INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable) VALUES
 (1,1,'Official Academy programme page','link','https://ycbn.org/programs/student-career-leadership-academy/index.html',0),
 (7,1,'Official programme flyer','link','https://ycbn.org/resources/career-leadership-academy-holiday-programme.webp',0),
 (9,1,'YCBN contact and registration help','link','https://ycbn.org/contact.html',0);

-- Enrollments ----------------------------------------------------------------
INSERT INTO enrollments (id, student_id, course_id, status, payment_status, enrolled_at, approved_at, approved_by, completed_at, progress_percent) VALUES
 (1,6,1,'completed','verified',DATE_SUB(NOW(),INTERVAL 90 DAY),DATE_SUB(NOW(),INTERVAL 89 DAY),2,DATE_SUB(NOW(),INTERVAL 30 DAY),100),
 (4,7,1,'active','pending',DATE_SUB(NOW(),INTERVAL 6 DAY),NULL,NULL,NULL,0),
 (8,10,1,'completed','verified',DATE_SUB(NOW(),INTERVAL 80 DAY),DATE_SUB(NOW(),INTERVAL 79 DAY),2,DATE_SUB(NOW(),INTERVAL 25 DAY),100),
 (11,13,1,'pending','pending',DATE_SUB(NOW(),INTERVAL 1 DAY),NULL,NULL,NULL,0);


-- Admission letters ----------------------------------------------------------
-- Issued for every enrollment immediately, including pending payments.
INSERT INTO admission_letters (student_id, enrollment_id, course_id, letter_number, verification_code, issued_at, status)
SELECT e.student_id, e.id, e.course_id,
       CONCAT('YCBN-ADM-', YEAR(e.enrolled_at), '-', LPAD(e.id, 4, '0')),
       CONCAT('ADM-', UPPER(SHA1(CONCAT('admission-', e.id, '-', e.student_id, '-', e.course_id)))),
       e.enrolled_at, 'issued'
FROM enrollments e;

-- Lesson progress ------------------------------------------------------------
INSERT INTO lesson_progress (enrollment_id, lesson_id, student_id) VALUES
 (1,1,6),(1,2,6),(1,3,6),(1,4,6),
 (4,7,7),(4,8,7),
 (8,1,10),(8,2,10),(8,3,10),(8,4,10);

-- Assignments ----------------------------------------------------------------
INSERT INTO assignments (id, course_id, module_id, instructor_id, title, description, instructions, due_date, max_score, allowed_extensions) VALUES
 (1,1,1,3,'Personal development reflection','Describe your strengths, your goals and the leadership habit you most want to build.','Upload a PDF or Word document of at least 400 words.',DATE_ADD(NOW(),INTERVAL 10 DAY),100,'pdf,doc,docx'),
 (2,1,2,4,'AI and digital skills task','Complete the practical spreadsheet and AI-assistance exercise.','Upload your completed spreadsheet as PDF or XLSX.',DATE_ADD(NOW(),INTERVAL 18 DAY),50,'pdf,xlsx,xls,docx'),
 (3,1,4,3,'Public speaking plan','Outline a three-minute talk on a topic you care about, with an opening, three points and a close.','Upload a short written response as PDF or DOCX.',DATE_ADD(NOW(),INTERVAL 7 DAY),100,'pdf,doc,docx');

INSERT INTO assignment_submissions (id, assignment_id, student_id, enrollment_id, comment, status, score, feedback, graded_by, graded_at) VALUES
 (1,1,6,1,'My first career reflection.','graded',82,'Clear strengths. Make your next step more specific.',3,DATE_SUB(NOW(),INTERVAL 3 DAY)),
 (2,1,7,4,'Please review my reflection.','submitted',NULL,NULL,NULL,NULL),
 (3,3,10,8,'Leadership scenario attached.','graded',90,'Thoughtful answer. Include one more real example.',3,DATE_SUB(NOW(),INTERVAL 2 DAY));

-- Examinations ---------------------------------------------------------------
INSERT INTO examinations (id, course_id, instructor_id, title, description, instructions, duration_minutes, pass_score, max_score, max_attempts, randomize_questions, randomize_options, prevent_duplicate, status) VALUES
 (1,1,3,'Academy Readiness Check','A short check of the programme basics and the support available to participants.','Answer all questions. Objective questions are graded automatically; essays are reviewed by a facilitator.',30,50,100,2,0,0,1,'published');

INSERT INTO exam_questions (id, exam_id, type, question, choices, correct_answer, points, sort_order) VALUES
 (1,1,'multiple_choice','How many learning areas does the Career & Leadership Academy cover?','Seven|Eight|Nine|Ten','Nine',15,1),
 (2,1,'true_false','The Academy is open only to students currently enrolled at school.','','False',15,2),
 (3,1,'short_answer','Which payment method does YCBN use for Academy registration?','','Airtel Money Pay',15,3),
 (4,1,'essay','Name one way the Academy removes distance as a barrier to participation.','','',25,4),
 (5,1,'matching','Match each item to its detail: Intakes / Delivery / Certificate','Intakes=13 Dec 2026 – 31 Jan 2027|Delivery=Live online|Certificate=YCBN','Delivery=Live online',30,5);

INSERT INTO exam_attempts (id, exam_id, student_id, enrollment_id, attempt_number, started_at, submitted_at, deadline_at, score, max_score, status) VALUES
 (1,1,6,1,1,DATE_SUB(NOW(),INTERVAL 8 DAY),DATE_SUB(NOW(),INTERVAL 8 DAY) + INTERVAL 20 MINUTE,DATE_SUB(NOW(),INTERVAL 8 DAY) + INTERVAL 30 MINUTE,85,100,'graded'),
 (2,1,10,8,1,DATE_SUB(NOW(),INTERVAL 4 DAY),DATE_SUB(NOW(),INTERVAL 4 DAY) + INTERVAL 22 MINUTE,DATE_SUB(NOW(),INTERVAL 4 DAY) + INTERVAL 30 MINUTE,45,100,'graded');

INSERT INTO exam_answers (attempt_id, question_id, answer_text, selected_answer, is_correct, points_earned) VALUES
 (1,1,NULL,'Nine',1,15),(1,2,NULL,'False',1,15),(1,3,NULL,'Airtel Money Pay',1,15),(1,4,'Sessions run live online, so participants can join from anywhere.',NULL,NULL,25),(1,5,NULL,'Delivery=Live online',1,30),
 (2,1,NULL,'Seven',0,0),(2,2,NULL,'False',1,15),(2,3,NULL,'Bank transfer',0,0),(2,4,'Travel is not needed.',NULL,NULL,0),(2,5,NULL,'Intakes=13 Dec 2026 – 31 Jan 2027',0,0);

-- Payments -------------------------------------------------------------------
INSERT INTO payments (id, student_id, enrollment_id, course_id, reference_number, amount, method, payer_name, payer_phone, transaction_date, status, verified_by, verified_at, receipt_number) VALUES
 (1,6,1,1,'PAY-2026-000001',50000,'mobile_money','Brian Okello','+256700300006',DATE_SUB(NOW(),INTERVAL 90 DAY),'verified',2,DATE_SUB(NOW(),INTERVAL 89 DAY),'RCP-2026-0001'),
 (4,7,4,1,'PAY-2026-000004',50000,'mobile_money','Ruth Achieng','+256700300007',DATE_SUB(NOW(),INTERVAL 6 DAY),'pending',NULL,NULL,NULL),
 (8,10,8,1,'PAY-2026-000008',50000,'bank_transfer','David Ssempa','+256700300010',DATE_SUB(NOW(),INTERVAL 80 DAY),'verified',2,DATE_SUB(NOW(),INTERVAL 79 DAY),'RCP-2026-0008'),
 (11,13,11,1,'PAY-2026-000011',50000,'mobile_money','Lydia Kabuye','+256700300013',DATE_SUB(NOW(),INTERVAL 1 DAY),'pending',NULL,NULL,NULL);


-- Certificates ---------------------------------------------------------------
INSERT INTO certificates (id, student_id, course_id, enrollment_id, certificate_number, verification_code, completion_date, issued_by, status) VALUES
 (1,6,1,1,'YCBN-CERT-2026-0001','VER-8F3A2C91B7',DATE_SUB(NOW(),INTERVAL 30 DAY),1,'active'),
 (2,10,1,8,'YCBN-CERT-2026-0002','VER-4D7E1A62C9',DATE_SUB(NOW(),INTERVAL 25 DAY),1,'active');

-- Announcements --------------------------------------------------------------
INSERT INTO announcements (id, author_id, course_id, title, content, type, audience, published_at) VALUES
 (1,1,NULL,'Welcome to the Career & Leadership Academy','Welcome to the Academy! Orientation materials for your current intake are now available in your dashboard.','general','all',DATE_SUB(NOW(),INTERVAL 3 DAY)),
 (2,3,1,'Live sessions for the current intake', 'Live online sessions for the current intake are listed in your dashboard. The joining link and session plan are in your course materials.','course','students',DATE_SUB(NOW(),INTERVAL 2 DAY)),
 (3,4,1,'AI and digital skills resources','Additional practice resources have been added to the AI & Digital Skills learning area.','course','students',DATE_SUB(NOW(),INTERVAL 1 DAY)),
 (4,2,NULL,'Payment verification turnaround','Airtel Money Pay confirmations are verified within one business day. Send your payment details to info@ycbn.org with your full name.','system','all',DATE_SUB(NOW(),INTERVAL 5 DAY));

-- Messages -------------------------------------------------------------------
INSERT INTO messages (sender_id, receiver_id, course_id, subject, body, is_read, read_at) VALUES
 (3,6,1,'Welcome to the Academy','Welcome Brian! Please start with the strengths lesson and let me know if you need anything.',1,DATE_SUB(NOW(),INTERVAL 20 DAY)),
 (6,3,1,'Question about university applications','Hello Sarah, could you clarify how to plan financially for university?',1,DATE_SUB(NOW(),INTERVAL 12 DAY)),
 (3,6,1,'Re: Question about university applications','I have posted a budgeting template in the lesson materials. Work through it before our next live session.',1,DATE_SUB(NOW(),INTERVAL 12 DAY)),
 (4,6,1,'Spreadsheet practice','Your spreadsheet submission was excellent. Keep practising.',0,NULL),
 (7,2,NULL,'Payment follow-up','Hello, I sent my Airtel Money confirmation yesterday. Could you confirm receipt?',0,NULL);

-- Notifications --------------------------------------------------------------
INSERT INTO notifications (user_id, title, body, type, link, is_read) VALUES
 (6,'New Academy announcement','A new Academy announcement has been published.','announcement','student/announcements',0),
 (6,'Assignment graded','Your career reflection submission has been graded.','grade','student/assignments',0),
 (7,'Payment pending','Your payment confirmation is awaiting verification.','payment','student/payments',1),
 (6,'Certificate available','Your Academy certificate is ready.','certificate','student/certificates',1),
 (3,'New student message','Brian Okello sent you a message.','message','instructor/messages',0);

-- Contact inquiries ----------------------------------------------------------
INSERT INTO contact_inquiries (name, email, phone, subject, message, status) VALUES
 ('Hassan Musa','hassan.musa@example.com','+256700400001','Registration help','How do I complete the Airtel Money payment and send my confirmation?','new'),
 ('Nora Kemigisa','nora.k@example.com','+256700400002','Supported places','Do you have supported places for participants who cannot afford the fee?','contacted'),
 ('Samuel Ore','samuel.ore@example.com','+254700400003','Group sponsorship','Can an organisation sponsor a group of participants?','closed');

-- Live classroom -------------------------------------------------------------
INSERT INTO classroom_sessions (id, course_id, instructor_id, title, description, scheduled_at, status) VALUES
 (1,1,3,'Session 1: Leadership & Personal Development','Join the live online room for guided goal setting and questions.',DATE_ADD(NOW(), INTERVAL 1 DAY),'scheduled');

-- Activity log ---------------------------------------------------------------
INSERT INTO activity_logs (user_id, action, module, description, severity) VALUES
 (1,'install','system','Academy portal installed with demonstration data.','info'),
 (2,'verify','payments','Payment PAY-2026-000011 is awaiting verification.','warning'),
 (3,'create','assignments','Created the Career direction reflection assignment.','info'),
 (4,'grade','assignments','Graded a leadership scenario submission for student 6.','info');

-- Settings -------------------------------------------------------------------
INSERT INTO academy_settings (`key`, `value`, `group`, `type`, `label`) VALUES
 ('site_name','YCBN Career & Leadership Academy','general','text','Academy name'),
 ('site_tagline','Build your skills · Explore your future · Lead with confidence','general','text','Tagline'),
 ('site_email','info@ycbn.org','general','email','Contact email'),
 ('site_phone','+256 756 173 796 / +256 760 315 494','general','text','Contact phone'),
 ('site_address','Kampala, Uganda','general','text','Physical address'),
 ('about_text','Youth Capacity Building Network (YCBN) is a youth-led development organisation working with communities across Uganda to advance sustainable Water, Sanitation and Hygiene (WASH) and youth empowerment through innovation and skills development.','general','textarea','About text'),
 ('currency','UGX','finance','text','Currency code'),
 ('payment_instructions','Pay by Airtel Money Pay: dial *185*9#, choose Pay / Merchant Payment, enter Merchant ID 7254276, confirm the account name Youth Capacity Building Network, enter the amount shown on the programme page and complete with your PIN. Then send your full name and payment confirmation to info@ycbn.org or WhatsApp +256 760 315 494.','finance','textarea','Payment instructions'),
 ('certificate_signatory','YCBN Academy Team','certificates','text','Authorised signatory'),
 ('certificate_second_signatory','Youth Capacity Building Network','certificates','text','Second signatory'),
 ('facebook_url','https://www.facebook.com/profile.php?id=61579627535321','social','text','Facebook URL'),
 ('twitter_url','#','social','text','Twitter URL'),
 ('linkedin_url','https://www.linkedin.com/company/tiny-bit-wiser/','social','text','LinkedIn URL'),
 ('instagram_url','https://www.instagram.com/youthcapacitybuildingnetwork','social','text','Instagram URL');


-- ============================================================================
-- Introduction to HTML course (instructor: Niringiyimaana Emmanuel)
-- ============================================================================
-- Introduction to HTML course
-- Instructor: Niringiyimaana Emmanuel (matched by email)
-- Content: original lesson notes summarised from the W3Schools HTML Tutorial
-- https://www.w3schools.com/html/ with direct reference links in learning materials.
-- Safe to run on a fresh install (after seed.sql) or on an existing installation.
SET NAMES utf8mb4;

INSERT INTO users (role_id, first_name, last_name, email, phone, password_hash, status, email_verified_at, created_at, updated_at)
SELECT (SELECT id FROM roles WHERE slug = 'instructor'), 'Niringiyimaana', 'Emmanuel', 'emmanuelniringiyimaana@gmail.com', NULL,
       '$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu', 'active', NOW(), NOW(), NOW()
FROM (SELECT 1) AS seed
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'emmanuelniringiyimaana@gmail.com');


INSERT INTO instructor_profiles (user_id, employee_id, specialization, qualifications, years_experience, created_at, updated_at)
SELECT u.id, 'YCBN-ICT-005', 'ICT', 'Web development and digital skills instructor', 0, NOW(), NOW()
FROM users u WHERE u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM instructor_profiles ip WHERE ip.user_id = u.id OR ip.employee_id = 'YCBN-ICT-005');


-- Reuse the existing account if present; the SELECT above only creates it when missing.

UPDATE instructor_profiles SET specialization = 'ICT' WHERE user_id = (SELECT id FROM users WHERE email = 'emmanuelniringiyimaana@gmail.com') AND (specialization IS NULL OR specialization = '');


INSERT INTO courses (category_id, instructor_id, code, title, slug, subtitle, description, objectives, requirements, duration_hours, price, level, language, max_students, completion_rule, status, featured)
SELECT (SELECT id FROM course_categories WHERE slug = 'ai-digital-skills'), (SELECT id FROM users WHERE email = 'emmanuelniringiyimaana@gmail.com'), 'YCBN-HTML1', 'Introduction to HTML', 'introduction-to-html', 'Beginner-friendly web fundamentals · self-paced', 'Learn the building blocks of the web with lessons adapted from the W3Schools HTML Tutorial. Start with the document skeleton, then practise elements, links, images, lists, tables, forms and semantic structure. Every lesson includes original short notes, example code and a link to the matching W3Schools reference and Try it exercise. Content is summarised for teaching purposes; full tutorials and exercises remain on W3Schools.', 'Explain what HTML does and how a browser uses it; Write a valid HTML5 document skeleton; Use elements, tags and attributes correctly; Create headings, paragraphs, links, images, lists and tables; Build a simple form and recognise common input types; Structure a page with semantic elements; Apply the skills in a small practice web page', 'No programming experience needed. A phone, tablet or computer with an internet connection and a browser. Use a simple text editor on your device or the free W3Schools Try it editor.', 8, 50000.00, 'beginner', 'English', 500, 80, 'published', 0
WHERE NOT EXISTS (SELECT 1 FROM courses WHERE code = 'YCBN-HTML1' OR slug = 'introduction-to-html');


INSERT INTO course_instructors (course_id, instructor_id, is_lead)
SELECT c.id, u.id, 1 FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM course_instructors ci WHERE ci.course_id = c.id AND ci.instructor_id = u.id);


INSERT INTO course_modules (course_id, title, description, sort_order, created_at, updated_at)
SELECT c.id, 'Getting Started with HTML', 'How HTML works, your first page, elements, attributes and document metadata.', 1, NOW(), NOW()
FROM courses c WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM course_modules m WHERE m.course_id = c.id AND m.title = 'Getting Started with HTML');


INSERT INTO course_modules (course_id, title, description, sort_order, created_at, updated_at)
SELECT c.id, 'Building Page Content', 'Headings, links, images, lists and tables - the content building blocks of a page.', 2, NOW(), NOW()
FROM courses c WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM course_modules m WHERE m.course_id = c.id AND m.title = 'Building Page Content');


INSERT INTO course_modules (course_id, title, description, sort_order, created_at, updated_at)
SELECT c.id, 'Forms, Semantics and Practice', 'Forms, semantic structure, a short practice project and the course knowledge check.', 3, NOW(), NOW()
FROM courses c WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM course_modules m WHERE m.course_id = c.id AND m.title = 'Forms, Semantics and Practice');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'What is HTML?', 'intro-html-what-is-html', 'Understand what HTML is, what a browser does with it, and what a web page is made of.', 'HTML stands for Hyper Text Markup Language. It is not a programming language: it is a markup language that describes the structure of a web page.

A browser reads an HTML file and turns the marked-up text into the page you see. The tags are not displayed; they tell the browser what each piece of content means.

Key ideas from the W3Schools introduction:
- HTML describes the structure of a web page.
- A page is made of elements; elements tell the browser how to display content.
- Elements label pieces of content, for example: this is a heading, this is a paragraph, this is a link.

Example of a very small page:
<!DOCTYPE html>
<html>
<head>
  <title>My first page</title>
</head>
<body>
  <h1>Hello, world</h1>
  <p>This is my first paragraph.</p>
</body>
</html>

Before you continue: open the W3Schools Try it editor linked in the materials and change the heading text. Notice how the browser updates when you edit the HTML.

Source for this topic: W3Schools HTML Introduction (https://www.w3schools.com/html/html_intro.asp).', 30, 1, 1, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-what-is-html' OR (l.course_id = c.id AND l.title = 'What is HTML?'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Introduction', 'link', 'https://www.w3schools.com/html/html_intro.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-what-is-html'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Introduction');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: a simple HTML document', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_default', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-what-is-html'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: a simple HTML document');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Your First HTML Page', 'intro-html-first-page', 'Create a valid HTML5 document with a doctype, head, title and body.', 'Every page starts with a document skeleton. The pieces you will use most often are:

<!DOCTYPE html>  tells the browser this is an HTML5 document.
<html>           the root element that wraps the whole page.
<head>           information about the page, not shown as page content.
<title>          the name in the browser tab and in search results.
<body>           the visible area: headings, text, images, links and more.

Build this file in a text editor and save it as index.html:
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Introduction to HTML</title>
</head>
<body>
  <h1>My first HTML page</h1>
  <p>I am learning HTML with the W3Schools tutorial.</p>
</body>
</html>

Open the file in a browser. Then change the title and the paragraph and refresh. This simple loop - edit, save, refresh - is how you will learn the rest of the course.

Good habits from the start: use lowercase tag names, indent nested tags, and close every element that needs a closing tag.

Source for this topic: W3Schools HTML Basic (https://www.w3schools.com/html/html_basic.asp).', 40, 2, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-first-page' OR (l.course_id = c.id AND l.title = 'Your First HTML Page'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Basic', 'link', 'https://www.w3schools.com/html/html_basic.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-first-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Basic');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: basic HTML structure', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_basic', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-first-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: basic HTML structure');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Elements, Tags and Nesting', 'intro-html-elements-tags', 'Recognise start tags, end tags, empty elements and nested elements.', 'An HTML element is everything from its start tag to its end tag:

<h1>A heading</h1>
Start tag: <h1>   Content: A heading   End tag: </h1>

A paragraph works the same way: <p>A paragraph.</p>

Empty elements have no content and no end tag. The line break <br> is one example; the image <img> is another.

Elements can be nested: they can contain other elements. A typical page has <html> on the outside, <body> inside it, and headings and paragraphs inside <body>. Keep the nesting tidy - close the innermost element first.

The W3Schools guide recommends lowercase tags. HTML is forgiving, but lowercase and properly closed tags make your code predictable and easier to maintain.

Quick practice:
1. Write a <p> element with a sentence inside it.
2. Put a <br> in the middle of the sentence.
3. Wrap the sentence in a <div> element and check that the page still looks right.

Source for this topic: W3Schools HTML Elements (https://www.w3schools.com/html/html_elements.asp).', 35, 3, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-elements-tags' OR (l.course_id = c.id AND l.title = 'Elements, Tags and Nesting'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Elements', 'link', 'https://www.w3schools.com/html/html_elements.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-elements-tags'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Elements');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools tag reference', 'link', 'https://www.w3schools.com/tags/default.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-elements-tags'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools tag reference');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Attributes and Page Metadata', 'intro-html-attributes-metadata', 'Use attributes to add information to elements, and understand what belongs in head.', 'Attributes give extra information about an element. They are written inside the start tag as name and value pairs:

<a href="https://www.w3schools.com">W3Schools</a>
<img src="logo.png" alt="Academy logo">

Common attributes you will meet early:
- href: the destination of a link
- src: the source file of an image or media element
- alt: alternative text for an image
- title: extra information, often shown as a tooltip
- class and id: hooks for CSS styling and JavaScript
- lang: the language of the document or part of it

The <head> element holds metadata: information about the page that is not displayed on the page itself. Useful head elements are <title>, <meta charset="UTF-8"> and <meta name="viewport" content="width=device-width, initial-scale=1.0">. The viewport tag helps your page work on phones.

Rule of thumb: content goes in <body>; information about the page goes in <head>.

Source for this topic: W3Schools HTML Attributes (https://www.w3schools.com/html/html_attributes.asp) and W3Schools HTML Head (https://www.w3schools.com/html/html_head.asp).', 40, 4, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-attributes-metadata' OR (l.course_id = c.id AND l.title = 'Attributes and Page Metadata'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Attributes', 'link', 'https://www.w3schools.com/html/html_attributes.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-attributes-metadata'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Attributes');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Head', 'link', 'https://www.w3schools.com/html/html_head.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-attributes-metadata'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Head');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Headings and Paragraphs', 'intro-html-headings-paragraphs', 'Use the heading hierarchy and paragraphs to give text structure and meaning.', 'Headings are titles and subtitles. HTML gives you six levels: <h1> to <h6>. <h1> is the most important and <h6> the least.

Use them in order: one main <h1> for the page, then <h2> for major sections, then <h3> for smaller sections. Do not pick a heading because of its size - pick it because of its meaning. You can change the size later with CSS.

Paragraphs use the <p> element. Browsers add space around paragraphs automatically, so you do not need to press Enter repeatedly.

<h1>Introduction to HTML</h1>
<p>HTML describes the structure of a web page.</p>
<h2>Why learn HTML?</h2>
<p>Every web page is built from it.</p>

Two useful small elements:
- <br> inserts a single line break.
- <hr> draws a thematic break, such as a separator between sections.

Source for this topic: W3Schools HTML Headings (https://www.w3schools.com/html/html_headings.asp) and W3Schools HTML Paragraphs (https://www.w3schools.com/html/html_paragraphs.asp).', 30, 1, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-headings-paragraphs' OR (l.course_id = c.id AND l.title = 'Headings and Paragraphs'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Headings', 'link', 'https://www.w3schools.com/html/html_headings.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-headings-paragraphs'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Headings');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Paragraphs', 'link', 'https://www.w3schools.com/html/html_paragraphs.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-headings-paragraphs'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Paragraphs');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Links and Navigation', 'intro-html-links', 'Connect pages with the anchor element, and choose the right path and target.', 'The <a> element creates a hyperlink. Its href attribute holds the destination, and the text between the tags is the link text people see.

<a href="https://www.w3schools.com/html/">HTML tutorial</a>

Two kinds of path:
- Absolute URL: a full address such as https://www.w3schools.com/html/. Use it for other websites.
- Relative URL: a path such as about.html or pages/contact.html. Use it for pages inside your own site.

The target attribute controls where the page opens. The default _self reuses the current tab; _blank opens a new tab. If you use _blank, add rel="noopener" for safer behaviour.

A link does not have to be text - an <img> inside an <a> becomes a clickable image. The mailto: scheme opens the visitor''s email app: <a href="mailto:info@ycbn.org">Email us</a>.

Write link text that describes the destination. "Read the HTML guide" is more useful than "click here".

Source for this topic: W3Schools HTML Links (https://www.w3schools.com/html/html_links.asp).', 40, 2, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-links' OR (l.course_id = c.id AND l.title = 'Links and Navigation'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Links', 'link', 'https://www.w3schools.com/html/html_links.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-links'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Links');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: link to another page', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_links_w3schools', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-links'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: link to another page');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Images and Alt Text', 'intro-html-images', 'Add images with src and alt, and use sensible sizes and formats.', 'The <img> element displays an image. It is an empty element: no closing tag.

<img src="images/logo.png" alt="Academy logo" width="200">

The src attribute tells the browser where to find the image. Use a relative path for images in your own project and a full URL for images hosted elsewhere.

The alt attribute describes the image. It is shown when the image cannot load, and screen readers use it to describe the picture to people who cannot see it. Write what the image means in this context, not just "image".

For size, W3Schools recommends CSS because it works better with styling:
<img src="logo.png" alt="Academy logo" style="width:200px;">
The width and height attributes also work and help the browser reserve space while the image loads.

Common formats: JPEG for photos, PNG for images that need transparency, SVG for sharp scalable graphics, GIF for simple animation. Large image files slow down a page, so keep them as small as you reasonably can and respect copyright when using images from the web.

Source for this topic: W3Schools HTML Images (https://www.w3schools.com/html/html_images.asp).', 35, 3, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-images' OR (l.course_id = c.id AND l.title = 'Images and Alt Text'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Images', 'link', 'https://www.w3schools.com/html/html_images.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-images'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Images');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: add an image', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_images', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-images'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: add an image');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Lists and Tables', 'intro-html-lists-tables', 'Organise related items with lists and tabular data with tables.', 'Use a list when items belong together.

Unordered list (bullets): <ul> with <li> items.
Ordered list (numbers): <ol> with <li> items.
Description list (terms and definitions): <dl> with <dt> for the term and <dd> for its description.

<ul>
  <li>HTML</li>
  <li>CSS</li>
  <li>JavaScript</li>
</ul>

Use a table when information naturally fits rows and columns, such as a timetable or a price comparison.

<table>
  <tr><th>Topic</th><th>Hours</th></tr>
  <tr><td>HTML basics</td><td>8</td></tr>
</table>

<table> is the container, <tr> is a row, <th> is a header cell and <td> is a normal data cell. <caption> can add a title to the table; <thead>, <tbody> and <tfoot> group its parts. Keep the number of cells consistent in each row.

Do not use tables for page layout - use CSS for that. Tables are for data.

Source for this topic: W3Schools HTML Lists (https://www.w3schools.com/html/html_lists.asp) and W3Schools HTML Tables (https://www.w3schools.com/html/html_tables.asp).', 45, 4, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-lists-tables' OR (l.course_id = c.id AND l.title = 'Lists and Tables'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Lists', 'link', 'https://www.w3schools.com/html/html_lists.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-lists-tables'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Lists');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Tables', 'link', 'https://www.w3schools.com/html/html_tables.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-lists-tables'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Tables');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Forms for User Input', 'intro-html-forms', 'Collect information with form elements, labels and common input types.', 'A form collects user input. The <form> element wraps the controls, and its action attribute says where the data should be sent when the user submits.

<form action="/signup" method="post">
  <label for="name">Full name</label>
  <input id="name" name="fullname" type="text">
  <input type="submit" value="Send">
</form>

Important details:
- The name attribute is the key sent with the value to the server.
- The id attribute connects a <label> to its control through the label''s for attribute. This helps accessibility and makes the label clickable.
- Common input types from the W3Schools guide: text, radio, checkbox, submit and button. HTML also provides email, password, number, date and others.
- Radio buttons let the visitor choose one option from a group; checkboxes allow zero or more.

Always label your inputs. A field with no label is hard to use, especially for people using assistive technology.

Source for this topic: W3Schools HTML Forms (https://www.w3schools.com/html/html_forms.asp) and HTML Input Types (https://www.w3schools.com/html/html_form_input_types.asp).', 45, 1, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-forms' OR (l.course_id = c.id AND l.title = 'Forms for User Input'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Forms', 'link', 'https://www.w3schools.com/html/html_forms.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-forms'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Forms');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Input Types', 'link', 'https://www.w3schools.com/html/html_form_input_types.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-forms'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Input Types');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Semantic HTML', 'intro-html-semantic', 'Use meaningful section tags so people and machines can understand your page.', 'A semantic element describes its meaning, not just how it looks. Compare <div class="header"> with <header>: the second one tells browsers, screen readers and search engines what the content is.

Common semantic elements from the W3Schools guide:
- <header>: introductory content for a page or section
- <nav>: a block of navigation links
- <main>: the main content of the document
- <article>: independent, self-contained content
- <section>: a section within a document
- <aside>: content alongside the main content
- <footer>: closing content for a page or section
- <figure> with <figcaption>: an illustration and its caption
- <details> with <summary>: content the visitor can open and close

A simple page outline:
<body>
  <header>...</header>
  <nav>...</nav>
  <main>
    <article>...</article>
  </main>
  <aside>...</aside>
  <footer>...</footer>
</body>

Why it matters: assistive tools can navigate the page more easily, search engines understand the structure better, and your code is easier for your future self to maintain.

Source for this topic: W3Schools HTML Semantic Elements (https://www.w3schools.com/html/html5_semantic_elements.asp).', 40, 2, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-semantic' OR (l.course_id = c.id AND l.title = 'Semantic HTML'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Semantic Elements', 'link', 'https://www.w3schools.com/html/html5_semantic_elements.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-semantic'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Semantic Elements');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Summary', 'link', 'https://www.w3schools.com/html/html_summary.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-semantic'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Summary');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Build a Small Web Page', 'intro-html-practice-page', 'Put the course together in one complete practice page.', 'Now build a single page called index.html that uses what you have learned. Aim for a simple personal introduction or a short "about my skills" page.

Checklist:
1. Start with <!DOCTYPE html> and <html lang="en">.
2. In <head>, add charset, viewport and a meaningful <title>.
3. In <body>, use <header> and <nav> for the top of the page.
4. Add one <h1> and at least two <h2> sections with paragraphs.
5. Include one link to another website and one relative link to a second page you create.
6. Add an image with useful alt text.
7. Add either an unordered or ordered list.
8. Add a small table of two or three rows.
9. Add a short form with a label, a text input and a submit button.
10. Wrap the main area in <main> and finish with <footer>.

Save the file and open it in your browser. Check that every link works, every image loads, and every input has a label. Then ask a friend to read the page and tell you what it is about - that is a good test of structure.

Optional: continue with the W3Schools HTML project page linked in the materials.

Built from the topics in the W3Schools HTML Tutorial (https://www.w3schools.com/html/default.asp).', 50, 3, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-practice-page' OR (l.course_id = c.id AND l.title = 'Build a Small Web Page'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Projects', 'link', 'https://www.w3schools.com/html/html_projects.php', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-practice-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Projects');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Examples', 'link', 'https://www.w3schools.com/html/html_examples.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-practice-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Examples');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Check Your Understanding', 'intro-html-check-understanding', 'Review the course, take the knowledge check and plan your next step.', 'You have covered the foundations of HTML. Review these before taking the course quiz:

- HTML describes the structure of a page; browsers render it, people read it.
- A document begins with <!DOCTYPE html>, then <html>, <head> and <body>.
- An element is start tag + content + end tag; empty elements such as <br> and <img> have no end tag.
- Attributes add details: href for links, src and alt for images, name and id for form controls.
- Headings run from <h1> (most important) to <h6> (least important).
- Lists group related items; tables show data in rows and columns.
- Forms collect input; labels make them usable.
- Semantic tags such as <header>, <nav>, <main> and <footer> describe the page structure.

Take the "Introduction to HTML - Knowledge Check" quiz from your course page. You need 3 out of 5 questions correct to pass.

Where to go next:
1. Practise the W3Schools HTML exercises and quiz linked in the materials.
2. Learn CSS to control how your page looks.
3. Then explore JavaScript to make pages interactive.

All lesson notes in this course are original summaries built from the W3Schools HTML Tutorial. The full tutorial, Try it editor and reference belong to W3Schools: https://www.w3schools.com/html/', 25, 4, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-check-understanding' OR (l.course_id = c.id AND l.title = 'Check Your Understanding'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Quiz', 'link', 'https://www.w3schools.com/html/html_quiz.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-check-understanding'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Quiz');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Exercises', 'link', 'https://www.w3schools.com/html/html_exercises.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-check-understanding'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Exercises');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Tutorial home', 'link', 'https://www.w3schools.com/html/default.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-check-understanding'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Tutorial home');


INSERT INTO quizzes (course_id, instructor_id, title, description, time_limit_minutes, pass_score, max_attempts, randomize_questions, randomize_options, show_results, status, created_at, updated_at)
SELECT c.id, u.id, 'Introduction to HTML - Knowledge Check', 'Five short questions on the foundations of HTML.', 15, 3.00, 3, 0, 0, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM quizzes q WHERE q.course_id = c.id AND q.title = 'Introduction to HTML - Knowledge Check');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element is the root of an HTML document?', 1.00, 1, 'The <html> element wraps the whole page; <head> and <body> live inside it.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<html>', 1, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<html>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<body>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<body>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<document>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<document>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which attribute gives a link its destination?', 1.00, 2, 'The <a> element uses href for the address. target only controls where it opens.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'src', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'src');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'href', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'href');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'alt', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'alt');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'target', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'target');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which attribute provides alternative text for an image?', 1.00, 3, 'alt belongs on <img> and is shown when the image cannot load or a screen reader describes it.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'title', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'title');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'alt', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'alt');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'label', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'label');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'caption', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'caption');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which heading level is the most important?', 1.00, 4, 'Headings run from <h1>, the most important, down to <h6>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h6>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<h6>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h1>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<h1>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<title>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<title>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element is meant for the main content of a page?', 1.00, 5, '<main> is the semantic element for a document''s main content.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<main>', 1, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<main>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<div>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<div>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<span>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<span>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<br>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<br>');


INSERT INTO assignments (course_id, module_id, instructor_id, title, description, instructions, due_date, max_score, allowed_extensions, max_file_size, allow_late, status, created_at, updated_at)
SELECT c.id, (SELECT m.id FROM course_modules m WHERE m.course_id=c.id AND m.title='Getting Started with HTML'), u.id, 'HTML Foundations Reflection', 'A short written reflection on what HTML is and how browsers use it.', 'Write 300-500 words answering: (1) What does HTML describe? (2) What is the difference between a tag and an element? (3) Give one example of an empty element. Upload a PDF or Word document.', DATE_ADD(NOW(), INTERVAL 7 DAY), 50.0, 'pdf,doc,docx', 15728640, 0, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM assignments a WHERE a.course_id = c.id AND a.title = 'HTML Foundations Reflection');


INSERT INTO assignments (course_id, module_id, instructor_id, title, description, instructions, due_date, max_score, allowed_extensions, max_file_size, allow_late, status, created_at, updated_at)
SELECT c.id, (SELECT m.id FROM course_modules m WHERE m.course_id=c.id AND m.title='Forms, Semantics and Practice'), u.id, 'Build a Personal Web Page', 'Create one complete HTML page that applies the whole course.', 'Save your work as index.html. Include a doctype, html lang, head with charset/viewport/title, one h1 and two h2 sections, a link, an image with useful alt text, a list, a table, a labelled form input, and semantic header/nav/main/footer tags. Upload the .html file (or a .zip containing it).', DATE_ADD(NOW(), INTERVAL 14 DAY), 100.0, 'html,zip,pdf,doc,docx', 15728640, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM assignments a WHERE a.course_id = c.id AND a.title = 'Build a Personal Web Page');


INSERT INTO quizzes (course_id, instructor_id, title, description, time_limit_minutes, pass_score, max_attempts, randomize_questions, randomize_options, show_results, status, created_at, updated_at)
SELECT c.id, u.id, 'Test 1: HTML Foundations', 'Short test on document structure, elements, attributes and metadata.', 15, 3.00, 3, 0, 0, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM quizzes q WHERE q.course_id = c.id AND q.title = 'Test 1: HTML Foundations');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'What does HTML stand for?', 1.00, 1, 'HTML means Hyper Text Markup Language.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'Hyper Text Markup Language', 1, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'Hyper Text Markup Language');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'High Text Markup Language', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'High Text Markup Language');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'Hyper Tabular Markup Language', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'Hyper Tabular Markup Language');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'Home Tool Markup Language', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'Home Tool Markup Language');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'What is the content between a start tag and an end tag called?', 1.00, 2, 'The element is the start tag, its content and the end tag together.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'An attribute', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'An attribute');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'The element content', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'The element content');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'A declaration', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'A declaration');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'A comment', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'A comment');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element holds information about the page that is not displayed?', 1.00, 3, 'Metadata such as title and charset belongs in <head>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<body>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<body>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<main>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<main>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<footer>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<footer>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which of these is an empty element with no end tag?', 1.00, 4, 'The line break <br> has no content and no end tag.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<p>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<p>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h1>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<h1>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<br>', 1, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<br>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<div>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<div>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'What should the first line of an HTML5 document be?', 1.00, 5, 'The doctype tells the browser to use HTML5 standards mode.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<html>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<html>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<!DOCTYPE html>', 1, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<!DOCTYPE html>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<?xml version=''1.0''?>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<?xml version=''1.0''?>');


INSERT INTO quizzes (course_id, instructor_id, title, description, time_limit_minutes, pass_score, max_attempts, randomize_questions, randomize_options, show_results, status, created_at, updated_at)
SELECT c.id, u.id, 'Test 2: Building Page Content', 'Short test on links, images, lists, tables and headings.', 15, 3.00, 3, 0, 0, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM quizzes q WHERE q.course_id = c.id AND q.title = 'Test 2: Building Page Content');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element creates a hyperlink?', 1.00, 1, 'The anchor element <a> defines a link.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<link>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<link>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<a>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<a>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<href>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<href>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<url>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<url>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which attribute gives an image its alternative text?', 1.00, 2, 'alt describes the image when it cannot load or a screen reader reads it.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'src', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'src');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'alt', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'alt');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'title', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'title');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'class', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'class');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which list shows items with numbers by default?', 1.00, 3, 'An ordered list <ol> numbers its items by default.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<ul>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<ul>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<ol>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<ol>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<dl>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<dl>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<li>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<li>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element defines a header cell in a table?', 1.00, 4, 'Header cells use <th>; normal data cells use <td>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<td>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<td>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<tr>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<tr>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<th>', 1, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<th>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<caption>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<caption>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which tag is used for the most important heading?', 1.00, 5, 'Headings run from <h1>, the most important, to <h6>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h6>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<h6>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h1>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<h1>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<title>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<title>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<strong>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<strong>');


INSERT INTO examinations (course_id, instructor_id, title, description, instructions, duration_minutes, pass_score, max_score, max_attempts, randomize_questions, randomize_options, prevent_duplicate, auto_submit, status, scheduled_at, created_at, updated_at)
SELECT c.id, u.id, 'Introduction to HTML - Final Examination', 'A graded final examination for the Introduction to HTML course.', 'Answer all questions. Objective answers are graded automatically; essay answers are graded by the instructor.', 60, 60.00, 100.00, 10, 0, 0, 0, 1, 'published', NULL, NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM examinations e WHERE e.course_id = c.id AND e.title = 'Introduction to HTML - Final Examination');


UPDATE examinations SET max_attempts=10, prevent_duplicate=0
WHERE course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
  AND title = 'Introduction to HTML - Final Examination';


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which element is the root of an HTML document?', '<html>|<body>|<head>|<main>', '<html>', NULL, 10.0, 1, 'The <html> element wraps the entire page.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which element is the root of an HTML document?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which attribute controls where a linked page opens?', 'href|target|src|alt', 'target', NULL, 10.0, 2, 'href gives the address; target controls the browsing context.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which attribute controls where a linked page opens?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'true_false', 'HTML tags are displayed in the browser along with the page content.', NULL, 'False', NULL, 10.0, 3, 'Browsers read tags but do not show them.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'HTML tags are displayed in the browser along with the page content.');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'true_false', 'The alt attribute should describe the purpose or content of an image.', NULL, 'True', NULL, 10.0, 4, 'Good alt text helps when images cannot load and for screen readers.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'The alt attribute should describe the purpose or content of an image.');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'short_answer', 'Which attribute gives an image its file path?', NULL, 'src', NULL, 10.0, 5, 'The src attribute points to the image file or URL.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which attribute gives an image its file path?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'short_answer', 'Which tag defines a row in a table?', NULL, 'tr', NULL, 10.0, 6, 'A table row is defined by <tr>.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which tag defines a row in a table?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which element is meant for independent, self-contained content?', '<article>|<span>|<br>|<b>', '<article>', NULL, 10.0, 7, 'An article can stand on its own.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which element is meant for independent, self-contained content?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which form control lets a learner choose one option from a group?', 'radio button|checkbox|textarea|submit button', 'radio button', NULL, 10.0, 8, 'Radio buttons allow one choice; checkboxes allow several.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which form control lets a learner choose one option from a group?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'essay', 'Explain why semantic HTML matters. Give at least two reasons.', NULL, NULL, NULL, 10.0, 9, 'Graded by the instructor.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Explain why semantic HTML matters. Give at least two reasons.');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'essay', 'Describe the steps to create and view your first HTML page.', NULL, NULL, NULL, 10.0, 10, 'Graded by the instructor.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Describe the steps to create and view your first HTML page.');



-- End of Introduction to HTML course upgrade.
