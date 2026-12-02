# YCBN Career & Leadership Academy — E-Learning Management System

A complete, offline-capable portal for the **YCBN Career & Leadership Academy** — ongoing online programmes from Youth Capacity Building Network, with new intakes announced regularly. Built with PHP 8.2, MySQL, vanilla JavaScript and a **locally compiled** Tailwind CSS build. It includes a public website plus distinct Super Administrator, Administrator, Instructor, Student and Parent experiences with real database-backed operations. Airtel Money Pay proof payments are the default; an online gateway checkout is available beside them.

### Programme facts (seed content)

| Detail | Value |
|---|---|
| Organiser | Youth Capacity Building Network (YCBN), Uganda |
| Programme | Career & Leadership Academy — continuous online programmes with regular intakes |
| Dates | Announced on the programme page as each new intake opens |
| Schedule | Live online sessions; the timetable for the current intake is published in the dashboard and course materials |
| Learning areas | 9 (stored as course categories); live sessions, exercises and consultation time in each intake |
| Registration fee | Shown on the programme page for the current intake, paid by Airtel Money Pay — Merchant ID 7254276 |
| Support | info@ycbn.org · 0756173796 / 0760315494 |
| Certificate | YCBN Career & Leadership Academy, with public online verification |

The seed catalogue has one published Academy overview programme (`ycbn-career-leadership-academy`) and nine published area programmes, including Personal Branding & Professional Networking. All branding, colours and contact details are editable from **Admin → Settings** and `config/app.php`.

---

## 1. What is included

| Area | Details |
|---|---|
| Public website | Home, About, Programmes, Course catalogue, Course details, Instructors, Admissions, FAQ, News, Contact enquiry form, Student login, Registration, Forgot/reset password, Public certificate verification |
| Student portal | Dashboard with charts/progress, enrolled courses, lesson player with materials and progress tracking, assignments with file upload, timed examinations, results, payments, certificates (PDF), **live classroom**, messaging with file attachments, announcements, profile |
| Instructor portal | Dashboard, course CRUD, modules, lessons (video URL or local upload), **live classroom with real-time WebRTC broadcast, session edit/delete, mic/camera controls and MP4 recording**, learning materials, assignments, submission grading, examinations, question builder, **manual essay grading**, student progress, messaging with file attachments, **editable professional profile (photo, contact, specialization, qualifications, biography)** |
| Administration | Statistics dashboard with charts, 17 management sections, payment verification, enrollment approval, certificate issue/revoke, instructor assignment, announcements, messages, reports, website content, settings, permissions matrix, activity logs |
| Assessments | Multiple choice, true/false, short answer, essay and matching questions; timed attempts, randomisation, duplicate prevention, auto-submit, auto grading plus manual essay grading |
| Quizzes & gradebook | Instructor quiz builder, question bank, grading rubrics, student quiz attempts, manual quiz grading, weighted gradebook entries and downloadable academic transcripts |
| Payments | Free and paid courses, manual bank/mobile-money/cash references with proof upload and admin verification, **online sandbox checkout**, optional Stripe Checkout with signed webhooks, coupons, installments, refunds, receipts and a full transaction ledger |
| Academic operations | Intakes, cohorts, course prerequisites, lesson drip-release dates, calendar events and certificate renewals |
| Community | Course reviews with moderation, discussion forum, alumni directory and profiles |
| Parent portal | Parent accounts linked to students, with read-only progress overview |
| Compliance & system | Consent records, GDPR export/delete requests, notification inbox, email queue, global search, API tokens and JSON endpoints, database backups, CSV bulk import/export, translations, scheduled reports and an editable permission matrix |
| Certificates | Unique certificate number and verification code, downloadable PDF, public verification page with audit log, admin-only revocation |
| Admission letters | Automatically issued when a student enrolls, even while payment is pending; printable preview, PDF download and per-student access control |
| Reporting | 9 report types with date/course/status filters, CSV and PDF downloads |
| Live classroom | Instructor schedules, edits and deletes sessions and opens an embedded Jitsi room for live video/audio with enrolled students. Our own live chat, attendance and session status stay in the app; no video is stored on the hosting account. |
| Message attachments | Students and instructors attach documents, images, audio, video or ZIP files to messages. Recipients download files from the message card; administrators can inspect all attachments from the message overview. |
| Security | `password_hash`/`password_verify`, PDO prepared statements, CSRF tokens, RBAC, session regeneration, login throttling and admin unlock, hashed single-use password reset links, upload validation, XSS escaping, activity logging, protected routes, upload execution blocking |

**67 MySQL tables**, fully keyed with primary/foreign keys, unique constraints, indexes and timestamps. The all-modules upgrade adds 25 tables, 6 payment/enrollment columns, 3 quiz columns and 26 permissions to the original 42-table schema.

---

## 2. Requirements

* XAMPP (Apache + PHP 8.2+ + MySQL/MariaDB) — or equivalent local stack
* PHP extensions: `pdo_mysql`, `mbstring`, `openssl`, `gd` and `fileinfo` (uploads fall back to signature checks if `fileinfo` is disabled)
* Node.js 18+ **only if** you want to rebuild the CSS; the compiled CSS is already committed
* A modern browser

The running application needs **no internet connection**: Tailwind CSS, Font Awesome, JavaScript, fonts and images are all local. Embedded YouTube lessons and future payment gateways are optional online integrations.

---

## 3. Installation (XAMPP)

### Step 1 — Place the project

Copy this folder into your XAMPP web root, for example:

```
C:\xampp\htdocs\ycbn-academy\
```

Point Apache's document root either at that folder or at its `public/` subdirectory. If the document root is the project folder, the root `index.php` automatically forwards to `public/index.php`.

### Step 2 — Start services

Start **Apache** and **MySQL** in the XAMPP control panel.

### Step 3 — Configure the database

If you cloned this repository, `config/database.php` is intentionally not tracked. Copy `config/database.example.php` to `config/database.php` first, then edit it. Also run `python scripts/restore_assets.py` once from the project root to recreate the logo, favicon and Font Awesome webfonts from their text payloads. XAMPP defaults are:

```php
'host'   => '127.0.0.1',
'port'   => '3306',
'dbname' => 'ycbn_career_academy',
'user'   => 'root',
'pass'   => '',
```

You do **not** need to create the database manually — the web installer does it. For a manual install see section 4.

### Step 4 — Run the one-time web installer

Visit:

```
http://localhost/ycbn-academy/install.php
```

Enter the super-administrator email and a password of at least 8 characters, then click **Install the Academy**. The installer:

1. Creates the `ycbn_career_academy` database
2. Imports `database/schema.sql`, `database/seed.sql` and `database/all_modules_upgrade.sql`
3. Sets your administrator credentials
4. Writes `storage/installed.lock`, which permanently disables the installer

If the installer shows **Already installed**, it has done its job. Remove `storage/installed.lock` manually only if you deliberately want to reinstall (this erases all data).

> The display name is **YCBN Career & Leadership Academy** (short code `YCBN`), operated by **Youth Capacity Building Network**. The database is `ycbn_career_academy`; demo login emails use `@ycbn.org`. The project folder name and the `academy_settings` table are kept as generic technical identifiers. The separate `ycbn_academy` database on this machine belongs to a different system and is not used by this portal.

### Step 5 — Build the CSS (optional)

The compiled stylesheet is already at `public/assets/css/app.css`. To rebuild after changing templates:

```bash
npm install
npm run build
```

Tailwind scans all PHP templates listed in `tailwind.config.js`. There is no CDN dependency.

### Step 6 — Launch

```
http://localhost/ycbn-academy/
```

Sign in with one of the demo accounts below (or the administrator credentials you chose during installation).

| Role | Email | Password |
|---|---|---|
| Super Administrator | `admin@ycbn.org` | `Admin@123` (or the password set in the installer) |
| Administrator | `operations@ycbn.org` | `Admin@123` |
| Instructor | `sarah.wanjiku@ycbn.org` | `Instructor@123` |
| Student | `brian.okello@ycbn.org` | `Student@123` |

Change these demo passwords before exposing the system to real users.

---

## 4. Manual database install (alternative)

```bash
mysql -u root -p -e "CREATE DATABASE ycbn_career_academy CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p ycbn_career_academy < database/schema.sql
mysql -u root -p ycbn_career_academy < database/seed.sql
mysql -u root -p ycbn_career_academy < database/all_modules_upgrade.sql
```

Then create `storage/installed.lock` (any JSON content) so the application knows setup is complete, and log in with the seed administrator credentials.

---

## 5. Folder structure

```
├── app/
│   ├── Controllers/      PublicController, AuthController, StudentController,
│   │                     InstructorController, AdminController, ClassroomController,
│   │                     QuizController, AssessmentController, AcademicController,
│   │                     CommunityController, CommerceController, NotificationController,
│   │                     SystemController
│   ├── Core/             DB, Model, Router, Controller, Auth, Validator, Upload, TableQuery
│   ├── Helpers/          Global helper functions (views, URLs, icons, formatting, notify/queue)
│   ├── Services/         Pdf, CertificateService, AdmissionService, MessageAttachments,
│   │                     PasswordResetService, PaymentService, GatewayService
│   └── routes.php        Route → controller/middleware map
├── config/               app.php, database.example.php
├── database/             schema.sql, seed.sql, all_modules_upgrade.sql,
│                         classroom_upgrade.sql, message_attachment_upgrade.sql,
│                         admission_upgrade.sql, password_reset_upgrade.sql, migrations/
├── resources/
│   ├── css/              Tailwind source
│   └── views/            layouts, components and all page templates
├── public/               Front controller, compiled assets, uploads
│   └── assets/js/        app.js and classroom.js (embedded meeting status, live chat)
├── storage/              Certificates, private uploads and logs
├── install.php           One-time installer
├── bootstrap.php         Autoloader, session, security headers
├── tailwind.config.js
├── package.json
└── tests/                smoke_test.py, table_pagination_test.py,
                          classroom_test.py, concurrency_test.py,
                          admission_test.py, account_access_test.py
```

All requests go through `public/index.php?r=route/name`. The router checks the route's middleware chain (`guest`, `auth`, `role:...`, `perm:...`) before dispatching to a controller. `perm:` routes consult the editable role/permission matrix; super administrators always pass.

---

## 6. Important workflows

* **Paid enrollment** — A student enrolls (status *pending*), submits a transaction reference, and an administrator verifies it. Only verification activates access. Submitting a reference never grants access by itself.
* **Certificate** — Issued automatically when lesson progress meets the course completion rule **and** a passing examination score exists; it can also be issued manually by an administrator. Revocation is administrator-only. Verify at `?r=verify-certificate`.
* **Examination** — Objective questions are graded on submission; essay/short-answer responses appear in **Instructor → Manual Grading**. Final grading can complete the course and issue the certificate.
* **Reports** — `Admin → Reports & Analytics` generates CSV or PDF files with filters. Use **Preview online** to review the same filtered report in the browser and print it (or save it as a PDF) without downloading first.
* **Certificate preview** — `Student → My Certificates → Preview` opens a print-ready HTML certificate; **Download PDF** remains available.
* **Admission letter** — Generated automatically the moment an enrollment is created, including paid courses whose payment is still pending. Find it under `Student → Admission Letters` or on the enrolled course card. Preview it online or download the PDF; the letter states that admission is provisional until payment verification.
* **Live classroom** — `Instructor → Live Classroom` schedules a session and opens the room. Live video and audio run in an **embedded Jitsi Meet room**, not through the hosting server; the default host is Element's public Jitsi instance because `meet.jit.si` now requires the room creator to log in. The room name is derived from the session id with a secret in `config/app.php` (`meeting.*`), so the instructor and enrolled students land in the same private room. Inside the video frame, the instructor can use Jitsi's microphone, camera, screen-share and recording controls. The buttons on our page only mark the class live or ended, which controls the classroom list, presence and chat. Students see the same room and can type in the **Live chat** panel; those messages are stored per session and delivered through our poll, so chat still works without a WebSocket service. Recordings are handled by Jitsi (or by the instructor externally) — no video is uploaded to the hosting account. If the embedded frame is blocked, use **Open in new tab**. Meetings are hosted by Jitsi, a third-party service; for fully private classes, point `meeting.jitsi_domain` at your own Jitsi server. From the instructor session list, **Edit** opens the session details and **Delete** removes the session and its chat history after confirmation; a class must be ended before it can be deleted.
* **Message attachments** — The student and instructor message composers accept one optional file per message (documents, images, audio, video or ZIP, up to the configured upload limit). The file is stored under `storage/message-attachments/` (outside the web root) with a safe generated filename, while the original name, size and MIME type are recorded with the message. Each message card shows a download link. The download endpoint serves the file only to the sender, the recipient or an administrator.
* **Quizzes** — Instructors publish quizzes with objective or written questions. Students submit attempts; objective answers auto-grade and written answers appear in **Instructor → Quiz Grading**. Results feed the gradebook and transcript.
* **Reviews and forum** — Students review enrolled courses; admins approve or reject before the rating affects the course. The forum has categories, topics and replies with admin moderation.
* **Parent portal** — An administrator links a parent account to a student under **Admin → Parent Links**; the parent then sees that student's course progress at `?r=parent/dashboard`.
* **Privacy and system tools** — Consent preferences, export/delete requests, notifications, email queue, translations, scheduled reports, API tokens, backups and bulk CSV import/export are all available from the portal navigation or Admin menu.

### Online payment configuration

Manual proof payments are unchanged: students still submit a reference and optional upload, and an administrator verifies it. The **Pay online** cards on `Student → Payments` are additional.

Settings live in `config/app.php` and can be overridden in **Admin → Payment Gateways** (stored in `academy_settings`):

| Setting | Environment variable | Default | Purpose |
|---|---|---|---|
| Provider | `PAYMENT_PROVIDER` | `sandbox` | `sandbox` runs fully offline; `stripe` uses Stripe Checkout |
| Currency | — | `UGX` | Checkout currency |
| Stripe secret key | `STRIPE_SECRET_KEY` | empty | Required to enable live Stripe Checkout |
| Stripe webhook secret | `STRIPE_WEBHOOK_SECRET` | empty | Verifies `Stripe-Signature` on incoming events |
| Force HTTPS | `FORCE_HTTPS` | `false` | Redirects all HTTP requests to HTTPS |

With the sandbox provider, the checkout page accepts any test card number (for example `4242424242424242`) and activates access locally. With Stripe configured, the student is redirected to Stripe's hosted Checkout. Point the Stripe webhook at:

```
https://your-domain/public/index.php?r=payment/gateway/webhook
```

Subscribe to `checkout.session.completed` and refund events. The webhook rejects unsigned or stale requests, records every event in `gateway_webhook_events`, and uses `PaymentService` so gateway and manual payments share the same activation/ledger logic. A 100% coupon activates access immediately without calling the gateway; installments activate the enrollment when the last installment is paid.

Locale choices (`en`, `fr`, `sw`) come from `app.i18n.available` in `config/app.php`. Users can save a preference from the top bar; translations are managed under **Admin → Translations**.

---

## 7. Testing

With the site running:

```bash
python tests/smoke_test.py http://localhost/ycbn-academy/public
```

The script exercises public pages, registration, login/logout, role restrictions, admin CRUD (including creating an instructor from All Users and confirming it appears in the Instructor module), enrollment, payment submission and verification, lesson progress, examinations, essay grading, certificate issuance/verification, structurally valid PDF downloads, online previews, CSV/PDF report downloads, two-way message attachments (send, receive, download, admin access, guest and other-student denial, and executable rejection), and instructor profile editing (save, validation, duplicate-email rejection, role denial and avatar upload). All 63 checks passed in the reference local installation.

Every listing uses server-side pagination (15 rows per page by default; change `tables.per_page` in `config/app.php`). That includes the admin/instructor/student tables, public course catalogue, programmes, instructor and news listings, student courses, examinations, certificates, announcements, messages, and manual exam grading. Filters and page links preserve each other, pages with more than one table keep each table's own page number, and out-of-range page numbers are clamped. The paginator's COUNT query keeps parameterised SELECT expressions, so listings with computed columns work correctly. To verify every listing across all three roles:

```bash
python tests/table_pagination_test.py http://localhost/ycbn-academy/public
```

It covers 54 checks in the reference local installation, including distinct row slices on later pages.

For the live classroom backend (pages, scheduling, presence, live chat, embedded Jitsi room and session edit/delete behaviour):

```bash
python tests/classroom_test.py http://localhost/ycbn-academy/public
```

It reports 53 checks in the reference local installation. It checks that both roles receive the same meeting URL and that the client no longer contains peer-to-peer WebRTC or recording code; it does not simulate Jitsi media quality.

The admission letter workflow has its own test:

```bash
python tests/admission_test.py http://localhost/ycbn-academy/public
```

It registers a new student, enrolls in a paid course before paying, verifies the letter is generated immediately, checks the preview and PDF, and confirms other students cannot access it. All 16 checks passed in the reference local installation.

For multi-user readiness, also run the concurrency test:

```bash
python tests/concurrency_test.py http://localhost/ycbn-academy/public
```

It registers, logs in and browses as 20 students at the same time, then verifies that login throttling, exam attempts and certificate issuance remain unique under concurrent requests.

For the account access flows (registration, login, forgot-password self-reset, admin password change, admin reset link, token reuse prevention, login lockout, and guest denial):

```bash
python tests/account_access_test.py http://localhost/ycbn-academy/public
```

It covers 14 checks in the reference local installation.

The extended modules were verified end to end in the reference local installation: quiz creation, objective submission, written-answer grading; online sandbox checkout with coupons, installments, refunds and signed webhooks; review moderation, forum posts, parent links, gradebook/transcript PDF, backups, API tokens, translations, consent/GDPR requests and the academic calendar. Temporary verification records were removed afterwards.

### Upgrading an older installation

If your database was created before the concurrency constraints were added, apply the migration once from phpMyAdmin or with MySQL CLI:

```bash
mysql -u root -p ycbn_career_academy < database/migrations/2026-11-17_concurrency.sql
```

Fresh installations get the same constraints directly from `database/schema.sql`.

If your database predates the live classroom feature, also apply:

```bash
mysql -u root -p ycbn_career_academy < database/classroom_upgrade.sql
```

This creates `classroom_sessions`, `classroom_participants`, `classroom_signals` and `classroom_messages` (live chat), plus one demo session. It is safe to run more than once. Fresh installations already get these tables from `database/schema.sql`. If you applied this upgrade before live chat was added, run it again — the existing tables are left untouched and only `classroom_messages` is created. Switching recordings to local downloads needs no database change; the recording columns stay for legacy data only.

If your database predates message attachments, apply this idempotent upgrade as well:

```bash
mysql -u root -p ycbn_career_academy < database/message_attachment_upgrade.sql
```

It adds filename, size and MIME columns to the existing `messages.attachment` field. Fresh installations already have them in `database/schema.sql`.

If your database predates admission letters, also apply:

```bash
mysql -u root -p ycbn_career_academy < database/admission_upgrade.sql
```

This creates `admission_letters` and backfills a letter for every existing enrollment, including pending payments. It is safe to run more than once.

If your database predates the password reset feature (forgot-password, admin reset links, login throttling table), also apply:

```bash
mysql -u root -p ycbn_career_academy < database/password_reset_upgrade.sql
```

This creates `password_resets` (hashed, single-use, expiring tokens) and `login_attempts` (failed-login tracking with timed lockout). It is safe to run more than once. Fresh installations already have these tables from `database/schema.sql`.

For any database created before the extended feature set, apply the all-modules upgrade:

```bash
mysql -u root -p ycbn_career_academy < database/all_modules_upgrade.sql
```

It is idempotent and safe to run repeatedly. It creates the 25 newer tables (quizzes enhancements, gradebook, reviews, forum, intakes/cohorts, coupons, installments, webhooks, consents, GDPR requests, API tokens, backups, translations, scheduled reports and others), adds the payment/cohort/rubric/proctor/quiz columns, backfills the Parent role and the 26 new permissions, and grants them to the appropriate roles. Fresh installations import it automatically via `install.php`. Local verification confirmed the migration can be applied twice without errors.

---

## 8. Security notes

* Database credentials live only in `config/database.php` and never reach the browser.
* Every state-changing form requires a CSRF token; every query uses PDO prepared statements.
* Sessions regenerate on login and are destroyed on logout; five failed logins trigger a 15-minute lockout.
* Uploads are extension- and MIME-checked, renamed, and Apache is configured to deny PHP execution inside `public/uploads/`.
* Message attachments are limited to an allowlist of documents, images, audio, video and ZIP files and stored outside the web root. Downloads are routed through PHP and allowed only for the message sender, recipient or an administrator, so guessing a storage path cannot read another user's file.
* Private directories (`app`, `config`, `database`, `resources`, `storage`, `vendor`) are blocked by `.htaccess`.
* Student controllers scope every record lookup to the authenticated user, preventing access to other students' data.
* Classroom recordings are never written to the server by the current client: the browser saves them on the instructor's machine. The upload endpoint was removed. A read-only playback route remains solely so recordings saved by older versions can still be retrieved; no new files are created under `public/uploads/classroom/`.
* Live chat is scoped to classroom sessions you can access (the owning instructor or an enrolled student), requires a CSRF token to post, caps messages at 1000 characters, applies a short anti-spam delay and is rendered as text in the browser so pasted HTML cannot execute.
* Classroom edit and delete endpoints are instructor-only, verify course/session ownership, require a CSRF token and refuse to delete a session while it is still live.
* Password reset tokens are hashed with SHA-256 in the database, expire after 30 minutes, are single-use (consumed on first reset), and the forgot-password page always returns the same message regardless of whether the email exists to prevent user enumeration. Admin reset links use the same token infrastructure and are visible only to admins for their managed users.
* Instructor profile changes are restricted to the signed-in instructor, require a CSRF token, check email uniqueness and cap text fields; the administrator-issued employee ID stays read-only. Avatar uploads use the same extension/MIME checks as other uploads.
* Creating or re-rolling a user with the instructor or student role from Admin → All Users now backfills the matching `instructor_profiles` / `student_profiles` row, so the account appears in its role module. Accounts created without a password receive the documented default and should change it at first login.
* Admission letters are scoped to the owning student and can only be previewed or downloaded by that account.
* Every certificate check is logged in `certificate_verifications`.
* Online payments are activated only through `PaymentService`, which records a receipt, a transaction-ledger entry and a notification in one transaction. The student is never recorded as the verifier of a gateway payment.
* Stripe webhooks require a configured shared secret, a valid `t`/`v1` signature and a timestamp within five minutes; duplicate event IDs are ignored.
* API tokens are shown once, stored only as SHA-256 hashes, revocable, expirable and required for the JSON endpoints.
* Consent changes and GDPR requests are timestamped, IP-recorded where applicable and scoped to the authenticated user.

For production, additionally enforce HTTPS, review file permissions, and replace optional external integrations with your approved services.

---

## 9. Troubleshooting

**"Session expired — please try again"** — the security token in the open form no longer matches your session (common after using the browser Back button, leaving a form open for a long time, or reinstalling). The form now refreshes itself automatically: enter your credentials again on the returned login page. If it happens repeatedly, make sure your browser accepts cookies for this site and that PHP's `session.save_path` is writable.

