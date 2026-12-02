<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;
use App\Core\Upload;
use App\Services\CertificateService;
use App\Services\MessageThreads;
use App\Services\PasswordResetService;
use App\Services\Pdf;

final class AdminController extends Controller
{
    /* ---------------------------------------------------------------------- */
    /* Generic entity configuration                                           */
    /* ---------------------------------------------------------------------- */
    private function entities(): array
    {
        $roles = DB::all('SELECT id, name FROM roles ORDER BY id');
        $roleOptions = array_map(static fn ($r) => [$r['id'], $r['name']], $roles);
        $categories = DB::all('SELECT id, name FROM course_categories ORDER BY name');
        $categoryOptions = array_map(static fn ($r) => [$r['id'], $r['name']], $categories);
        $courses = DB::all('SELECT id, title FROM courses ORDER BY title');
        $courseOptions = array_map(static fn ($r) => [$r['id'], $r['title']], $courses);
        $students = DB::all("SELECT u.id, CONCAT(u.first_name,' ',u.last_name) AS name FROM users u WHERE u.role_id=4 ORDER BY name");
        $studentOptions = array_map(static fn ($r) => [$r['id'], $r['name']], $students);
        $instructors = DB::all("SELECT u.id, CONCAT(u.first_name,' ',u.last_name) AS name FROM users u WHERE u.role_id=3 ORDER BY name");
        $instructorOptions = array_map(static fn ($r) => [$r['id'], $r['name']], $instructors);
        $statusOptions = [['active', 'Active'], ['suspended', 'Suspended'], ['pending', 'Pending']];
        $publishOptions = [['draft', 'Draft'], ['published', 'Published'], ['archived', 'Archived']];
        $payStatus = [['pending', 'Pending'], ['verified', 'Verified'], ['rejected', 'Rejected'], ['refunded', 'Refunded']];

        $entities = [
            'users' => [
                'label' => 'All Users', 'table' => 'users',
                'select' => 'SELECT u.*, r.name AS role_name FROM users u LEFT JOIN roles r ON r.id=u.role_id',
                'order' => 'u.id DESC',
                'columns' => ['id' => 'ID', 'first_name' => 'First name', 'last_name' => 'Last name', 'email' => 'Email', 'phone' => 'Phone', 'role_name' => 'Role', 'status' => 'Status'],
                'fields' => [
                    ['first_name', 'First name', 'text', '', true], ['last_name', 'Last name', 'text', '', true],
                    ['email', 'Email', 'email', '', true], ['phone', 'Phone', 'text'],
                    ['role_id', 'Role', 'select', $roleOptions, true], ['status', 'Status', 'select', $statusOptions, true],
                    ['password', 'New password (leave blank to keep)', 'password'],
                ],
            ],
            'students' => [
                'label' => 'Students', 'table' => 'users',
                'select' => "SELECT u.*, sp.student_id, r.name AS role_name FROM users u JOIN student_profiles sp ON sp.user_id=u.id LEFT JOIN roles r ON r.id=u.role_id",
                'where' => 'u.role_id=4', 'order' => 'u.id DESC',
                'columns' => ['student_id' => 'Student ID', 'first_name' => 'First name', 'last_name' => 'Last name', 'email' => 'Email', 'phone' => 'Phone', 'status' => 'Status'],
                'fields' => [
                    ['first_name', 'First name', 'text', '', true], ['last_name', 'Last name', 'text', '', true],
                    ['email', 'Email', 'email', '', true], ['phone', 'Phone', 'text'],
                    ['status', 'Status', 'select', $statusOptions, true],
                    ['student_id', 'Student ID', 'text', '', true],
                    ['password', 'New password (blank = unchanged)', 'password'],
                ],
            ],
            'instructors' => [
                'label' => 'Instructors', 'table' => 'users',
                'select' => "SELECT u.*, ip.employee_id, ip.specialization, r.name AS role_name FROM users u JOIN instructor_profiles ip ON ip.user_id=u.id LEFT JOIN roles r ON r.id=u.role_id",
                'where' => 'u.role_id=3', 'order' => 'u.id DESC',
                'columns' => ['employee_id' => 'Employee ID', 'first_name' => 'First name', 'last_name' => 'Last name', 'email' => 'Email', 'specialization' => 'Specialization', 'status' => 'Status'],
                'fields' => [
                    ['first_name', 'First name', 'text', '', true], ['last_name', 'Last name', 'text', '', true],
                    ['email', 'Email', 'email', '', true], ['phone', 'Phone', 'text'],
                    ['status', 'Status', 'select', $statusOptions, true],
                    ['employee_id', 'Employee ID', 'text', '', true], ['specialization', 'Specialization', 'text'],
                    ['password', 'New password (blank = unchanged)', 'password'],
                ],
            ],
            'categories' => [
                'label' => 'Categories', 'table' => 'course_categories', 'select' => 'SELECT * FROM course_categories', 'order' => 'sort_order, id',
                'columns' => ['id' => 'ID', 'name' => 'Name', 'slug' => 'Slug', 'status' => 'Status', 'sort_order' => 'Order'],
                'fields' => [
                    ['name', 'Name', 'text', '', true], ['slug', 'Slug', 'text', '', true],
                    ['description', 'Description', 'textarea'], ['icon', 'Icon key', 'text'],
                    ['status', 'Status', 'select', [['active', 'Active'], ['inactive', 'Inactive']], true],
                    ['sort_order', 'Sort order', 'number'],
                ],
            ],
            'courses' => [
                'label' => 'Courses', 'table' => 'courses',
                'select' => 'SELECT c.*, cat.name AS category_name, CONCAT(u.first_name," ",u.last_name) AS instructor_name FROM courses c LEFT JOIN course_categories cat ON cat.id=c.category_id LEFT JOIN users u ON u.id=c.instructor_id',
                'order' => 'c.id DESC',
                'columns' => ['id' => 'ID', 'code' => 'Code', 'title' => 'Title', 'category_name' => 'Category', 'instructor_name' => 'Instructor', 'price' => 'Price', 'status' => 'Status'],
                'fields' => [
                    ['title', 'Title', 'text', '', true], ['code', 'Code', 'text', '', true],
                    ['slug', 'Slug', 'text', '', true], ['category_id', 'Category', 'select', $categoryOptions, true],
                    ['instructor_id', 'Instructor', 'select', $instructorOptions],
                    ['subtitle', 'Subtitle', 'text'], ['description', 'Description', 'textarea'],
                    ['objectives', 'Objectives', 'textarea'], ['requirements', 'Requirements', 'textarea'],
                    ['duration_hours', 'Duration (hours)', 'number'], ['price', 'Price (UGX)', 'number'], ['old_price', 'Old price', 'number'],
                    ['level', 'Level', 'select', [['beginner', 'Beginner'], ['intermediate', 'Intermediate'], ['advanced', 'Advanced'], ['all_levels', 'All levels']]],
                    ['language', 'Language', 'text'], ['max_students', 'Enrollment limit', 'number'], ['completion_rule', 'Completion rule %', 'number'],
                    ['status', 'Status', 'select', $publishOptions, true], ['featured', 'Featured (1/0)', 'number'],
                    ['thumbnail', 'Thumbnail', 'file'],
                ],
                'fileField' => 'thumbnail', 'fileDir' => 'thumbnails', 'fileTypes' => 'images',
            ],
            'modules' => [
                'label' => 'Modules', 'table' => 'course_modules',
                'select' => 'SELECT m.*, c.title AS course_title FROM course_modules m JOIN courses c ON c.id=m.course_id', 'order' => 'm.id DESC',
                'columns' => ['id' => 'ID', 'title' => 'Title', 'course_title' => 'Course', 'sort_order' => 'Order'],
                'fields' => [['course_id', 'Course', 'select', $courseOptions, true], ['title', 'Title', 'text', '', true], ['description', 'Description', 'textarea'], ['sort_order', 'Sort order', 'number']],
            ],
            'lessons' => [
                'label' => 'Lessons', 'table' => 'lessons',
                'select' => 'SELECT l.*, c.title AS course_title FROM lessons l JOIN courses c ON c.id=l.course_id', 'order' => 'l.id DESC',
                'columns' => ['id' => 'ID', 'title' => 'Title', 'course_title' => 'Course', 'duration_minutes' => 'Minutes', 'status' => 'Status'],
                'fields' => [
                    ['course_id', 'Course', 'select', $courseOptions, true], ['module_id', 'Module ID', 'number', '', true],
                    ['title', 'Title', 'text', '', true], ['slug', 'Slug', 'text', '', true], ['description', 'Description', 'textarea'],
                    ['content', 'Content', 'textarea'], ['video_url', 'Video URL', 'text'], ['duration_minutes', 'Duration (minutes)', 'number'],
                    ['sort_order', 'Sort order', 'number'], ['is_preview', 'Preview (1/0)', 'number'],
                    ['status', 'Status', 'select', [['draft', 'Draft'], ['published', 'Published']]],
                    ['video_file', 'Local video', 'file'],
                ],
                'fileField' => 'video_file', 'fileDir' => 'materials', 'fileTypes' => 'videos',
            ],
            'materials' => [
                'label' => 'Materials', 'table' => 'learning_materials',
                'select' => 'SELECT lm.*, l.title AS lesson_title FROM learning_materials lm JOIN lessons l ON l.id=lm.lesson_id', 'order' => 'lm.id DESC',
                'columns' => ['id' => 'ID', 'title' => 'Title', 'lesson_title' => 'Lesson', 'type' => 'Type', 'downloadable' => 'Downloadable'],
                'fields' => [
                    ['lesson_id', 'Lesson ID', 'number', '', true], ['course_id', 'Course', 'select', $courseOptions, true],
                    ['title', 'Title', 'text', '', true],
                    ['type', 'Type', 'select', [['pdf', 'PDF'], ['ppt', 'PowerPoint'], ['audio', 'Audio'], ['video', 'Video'], ['document', 'Document'], ['link', 'Link']]],
                    ['external_url', 'External URL', 'text'], ['file_path', 'File path', 'text'], ['downloadable', 'Downloadable (1/0)', 'number'], ['sort_order', 'Sort order', 'number'],
                    ['file', 'Upload file', 'file'],
                ],
                'fileField' => 'file', 'fileColumn' => 'file_path', 'fileDir' => 'materials', 'fileTypes' => 'docs',
            ],
            'assignments' => [
                'label' => 'Assignments', 'table' => 'assignments',
                'select' => 'SELECT a.*, c.title AS course_title FROM assignments a JOIN courses c ON c.id=a.course_id', 'order' => 'a.id DESC',
                'columns' => ['id' => 'ID', 'title' => 'Title', 'course_title' => 'Course', 'due_date' => 'Due', 'max_score' => 'Max score', 'status' => 'Status'],
                'fields' => [
                    ['course_id', 'Course', 'select', $courseOptions, true], ['title', 'Title', 'text', '', true],
                    ['description', 'Description', 'textarea'], ['instructions', 'Instructions', 'textarea'],
                    ['due_date', 'Due date', 'datetime'], ['max_score', 'Max score', 'number'], ['allowed_extensions', 'Allowed extensions', 'text'],
                    ['max_file_size', 'Max file size', 'number'], ['allow_late', 'Allow late (1/0)', 'number'],
                    ['status', 'Status', 'select', [['published', 'Published'], ['draft', 'Draft'], ['closed', 'Closed']]],
                ],
            ],
            'exams' => [
                'label' => 'Examinations', 'table' => 'examinations',
                'select' => 'SELECT e.*, c.title AS course_title FROM examinations e JOIN courses c ON c.id=e.course_id', 'order' => 'e.id DESC',
                'columns' => ['id' => 'ID', 'title' => 'Title', 'course_title' => 'Course', 'duration_minutes' => 'Minutes', 'pass_score' => 'Pass mark', 'status' => 'Status'],
                'fields' => [
                    ['course_id', 'Course', 'select', $courseOptions, true], ['title', 'Title', 'text', '', true],
                    ['description', 'Description', 'textarea'], ['instructions', 'Instructions', 'textarea'],
                    ['duration_minutes', 'Duration (minutes)', 'number'], ['pass_score', 'Pass score', 'number'], ['max_score', 'Max score', 'number'],
                    ['max_attempts', 'Max attempts', 'number'], ['randomize_questions', 'Randomise questions (1/0)', 'number'],
                    ['randomize_options', 'Randomise options (1/0)', 'number'], ['prevent_duplicate', 'Prevent duplicates (1/0)', 'number'],
                    ['auto_submit', 'Auto submit (1/0)', 'number'],
                    ['status', 'Status', 'select', [['published', 'Published'], ['draft', 'Draft'], ['closed', 'Closed']]],
                ],
            ],
            'enrollments' => [
                'label' => 'Enrollments', 'table' => 'enrollments',
                'select' => 'SELECT e.*, CONCAT(u.first_name," ",u.last_name) AS student_name, c.title AS course_title FROM enrollments e JOIN users u ON u.id=e.student_id JOIN courses c ON c.id=e.course_id',
                'order' => 'e.id DESC',
                'columns' => ['id' => 'ID', 'student_name' => 'Student', 'course_title' => 'Course', 'progress_percent' => 'Progress %', 'status' => 'Status', 'payment_status' => 'Payment'],
                'fields' => [
                    ['student_id', 'Student', 'select', $studentOptions, true], ['course_id', 'Course', 'select', $courseOptions, true],
                    ['status', 'Status', 'select', [['pending', 'Pending'], ['active', 'Active'], ['completed', 'Completed'], ['cancelled', 'Cancelled']]],
                    ['payment_status', 'Payment status', 'select', [['not_required', 'Not required'], ['pending', 'Pending'], ['verified', 'Verified'], ['refunded', 'Refunded']]],
                    ['progress_percent', 'Progress %', 'number'],
                ],
            ],
            'payments' => [
                'label' => 'Payments', 'table' => 'payments',
                'select' => 'SELECT p.*, CONCAT(u.first_name," ",u.last_name) AS student_name, c.title AS course_title FROM payments p JOIN users u ON u.id=p.student_id LEFT JOIN courses c ON c.id=p.course_id',
                'order' => 'p.id DESC',
                'columns' => ['id' => 'ID', 'reference_number' => 'Reference', 'student_name' => 'Student', 'course_title' => 'Course', 'amount' => 'Amount', 'method' => 'Method', 'status' => 'Status'],
                'fields' => [
                    ['reference_number', 'Reference', 'text', '', true], ['student_id', 'Student', 'select', $studentOptions, true],
                    ['course_id', 'Course', 'select', $courseOptions], ['amount', 'Amount', 'number'],
                    ['method', 'Method', 'select', [['bank_transfer', 'Bank transfer'], ['mobile_money', 'Mobile money'], ['cash', 'Cash'], ['card', 'Card'], ['other', 'Other']]],
                    ['payer_name', 'Payer name', 'text'], ['payer_phone', 'Payer phone', 'text'], ['transaction_date', 'Transaction date', 'date'],
                    ['status', 'Status', 'select', $payStatus], ['rejection_reason', 'Rejection reason', 'textarea'],
                ],
            ],
            'certificates' => [
                'label' => 'Certificates', 'table' => 'certificates',
                'select' => 'SELECT cert.*, CONCAT(u.first_name," ",u.last_name) AS student_name, c.title AS course_title FROM certificates cert JOIN users u ON u.id=cert.student_id JOIN courses c ON c.id=cert.course_id',
                'order' => 'cert.id DESC',
                'columns' => ['id' => 'ID', 'certificate_number' => 'Number', 'student_name' => 'Student', 'course_title' => 'Course', 'issued_at' => 'Issued', 'status' => 'Status'],
                'fields' => [
                    ['certificate_number', 'Number', 'text', '', true], ['verification_code', 'Verification code', 'text', '', true],
                    ['status', 'Status', 'select', [['active', 'Active'], ['revoked', 'Revoked']]],
                    ['revoke_reason', 'Revoke reason', 'textarea'],
                ],
            ],
            'announcements' => [
                'label' => 'Announcements', 'table' => 'announcements',
                'select' => 'SELECT a.*, CONCAT(u.first_name," ",u.last_name) AS author_name FROM announcements a JOIN users u ON u.id=a.author_id', 'order' => 'a.id DESC',
                'columns' => ['id' => 'ID', 'title' => 'Title', 'author_name' => 'Author', 'type' => 'Type', 'audience' => 'Audience', 'status' => 'Status'],
                'fields' => [
                    ['title', 'Title', 'text', '', true], ['content', 'Content', 'textarea', '', true],
                    ['course_id', 'Course ID (0 = general)', 'number'],
                    ['type', 'Type', 'select', [['general', 'General'], ['course', 'Course'], ['system', 'System']]],
                    ['audience', 'Audience', 'select', [['all', 'All'], ['students', 'Students'], ['instructors', 'Instructors']]],
                    ['status', 'Status', 'select', [['draft', 'Draft'], ['published', 'Published']]], ['published_at', 'Published at', 'datetime'],
                ],
            ],
            'messages' => [
                'label' => 'Messages', 'table' => 'messages',
                'select' => 'SELECT m.*, CONCAT(s.first_name," ",s.last_name) AS sender_name, CONCAT(r.first_name," ",r.last_name) AS receiver_name FROM messages m JOIN users s ON s.id=m.sender_id JOIN users r ON r.id=m.receiver_id',
                'order' => 'm.id DESC',
                'columns' => ['id' => 'ID', 'sender_name' => 'From', 'receiver_name' => 'To', 'subject' => 'Subject', 'created_at' => 'Date', 'is_read' => 'Read'],
                'readonly' => true,
            ],
            'inquiries' => [
                'label' => 'Contact Inquiries', 'table' => 'contact_inquiries', 'select' => 'SELECT * FROM contact_inquiries', 'order' => 'id DESC',
                'columns' => ['id' => 'ID', 'name' => 'Name', 'email' => 'Email', 'subject' => 'Subject', 'status' => 'Status', 'created_at' => 'Received'],
                'fields' => [['status', 'Status', 'select', [['new', 'New'], ['contacted', 'Contacted'], ['closed', 'Closed']]]],
            ],
            'logs' => [
                'label' => 'Activity Logs', 'table' => 'activity_logs',
                'select' => 'SELECT al.*, CONCAT(u.first_name," ",u.last_name) AS user_name FROM activity_logs al LEFT JOIN users u ON u.id=al.user_id', 'order' => 'al.id DESC',
                'columns' => ['id' => 'ID', 'user_name' => 'User', 'action' => 'Action', 'module' => 'Module', 'description' => 'Description', 'severity' => 'Severity', 'created_at' => 'When'],
                'readonly' => true,
            ],
        ];

        // Field definitions may omit the optional "options" and "required" parts.
        // Normalise them to five elements so both the form view and the save
        // handler can destructure safely without PHP emitting undefined-key warnings.
        foreach ($entities as &$definition) {
            if (!isset($definition['fields']) || !is_array($definition['fields'])) { continue; }
            $fields = [];
            foreach ($definition['fields'] as $field) {
                $type = $field[2] ?? 'text';
                $options = $field[3] ?? [];
                if ($type === 'select' && !is_array($options)) { $options = []; }
                $fields[] = [
                    $field[0] ?? '',
                    $field[1] ?? '',
                    $type,
                    $options,
                    (bool) ($field[4] ?? false),
                ];
            }
            $definition['fields'] = $fields;
        }
        unset($definition);

        return $entities;
    }

    /* ---------------------------------------------------------------------- */
    /* Dashboard                                                              */
    /* ---------------------------------------------------------------------- */
    public function dashboard(): void
    {
        $stats = [
            'students'      => (int) DB::scalar('SELECT COUNT(*) FROM users WHERE role_id=4'),
            'active_students'=> (int) DB::scalar('SELECT COUNT(*) FROM users WHERE role_id=4 AND status="active"'),
            'instructors'   => (int) DB::scalar('SELECT COUNT(*) FROM users WHERE role_id=3'),
            'courses'       => (int) DB::scalar('SELECT COUNT(*) FROM courses'),
            'enrollments'   => (int) DB::scalar('SELECT COUNT(*) FROM enrollments'),
            'completed'     => (int) DB::scalar('SELECT COUNT(*) FROM enrollments WHERE status="completed"'),
            'pending_payments'=>(int) DB::scalar('SELECT COUNT(*) FROM payments WHERE status="pending"'),
            'confirmed'     => (int) DB::scalar('SELECT COUNT(*) FROM payments WHERE status="verified"'),
            'certificates'  => (int) DB::scalar('SELECT COUNT(*) FROM certificates WHERE status="active"'),
            'revenue'       => (float) DB::scalar('SELECT COALESCE(SUM(amount),0) FROM payments WHERE status="verified"'),
        ];
        $enrollmentChart = DB::all(
            'SELECT DATE_FORMAT(created_at,"%b %Y") AS label, COUNT(*) AS total FROM enrollments GROUP BY YEAR(created_at), MONTH(created_at) ORDER BY YEAR(created_at), MONTH(created_at) LIMIT 8'
        );
        $revenueChart = DB::all(
            'SELECT DATE_FORMAT(transaction_date,"%b") AS label, SUM(amount) AS total FROM payments WHERE status="verified" GROUP BY MONTH(transaction_date) ORDER BY MONTH(transaction_date) LIMIT 12'
        );
        $courseChart = DB::all(
            'SELECT c.title, COUNT(e.id) AS total FROM courses c LEFT JOIN enrollments e ON e.course_id=c.id GROUP BY c.id ORDER BY total DESC LIMIT 6'
        );
        $recentUsers = DB::all('SELECT id, first_name, last_name, email, created_at FROM users ORDER BY id DESC LIMIT 6');
        $recentPayments = DB::all('SELECT p.*, CONCAT(u.first_name," ",u.last_name) AS student_name FROM payments p JOIN users u ON u.id=p.student_id ORDER BY p.id DESC LIMIT 6');
        $activities = DB::all('SELECT al.*, CONCAT(u.first_name," ",u.last_name) AS user_name FROM activity_logs al LEFT JOIN users u ON u.id=al.user_id ORDER BY al.id DESC LIMIT 8');
        $pending = DB::all('SELECT id, reference_number, amount, student_id FROM payments WHERE status="pending" ORDER BY id DESC LIMIT 5');
        $this->render('admin/dashboard', [
            'title' => 'Administration Dashboard', 'active' => 'admin/dashboard',
            'stats' => $stats, 'enrollmentChart' => $enrollmentChart, 'revenueChart' => $revenueChart,
            'courseChart' => $courseChart, 'recentUsers' => $recentUsers, 'recentPayments' => $recentPayments,
            'activities' => $activities, 'pending' => $pending,
        ], 'dashboard');
    }

    /** Real SQL columns used by the generic entity search (SELECT aliases are not valid in WHERE). */
    private function entitySearchColumns(string $name): array
    {
        return match ($name) {
            'users'        => ['u.first_name', 'u.last_name', 'u.email', 'u.phone', 'r.name'],
            'students'     => ['u.first_name', 'u.last_name', 'u.email', 'u.phone', 'sp.student_id'],
            'instructors'  => ['u.first_name', 'u.last_name', 'u.email', 'u.phone', 'ip.employee_id', 'ip.specialization'],
            'categories'   => ['name', 'slug', 'description'],
            'courses'      => ['c.title', 'c.code', 'c.subtitle', 'c.description', 'cat.name'],
            'modules'      => ['m.title', 'c.title'],
            'lessons'      => ['l.title', 'l.slug', 'l.description', 'c.title'],
            'materials'    => ['lm.title', 'lm.type', 'l.title'],
            'assignments'  => ['a.title', 'a.description', 'a.instructions', 'c.title'],
            'exams'        => ['e.title', 'e.description', 'e.instructions', 'c.title'],
            'enrollments'  => ['u.first_name', 'u.last_name', 'c.title', 'e.status', 'e.payment_status'],
            'payments'     => ['p.reference_number', 'p.method', 'p.payer_name', 'p.payer_phone', 'u.first_name', 'u.last_name', 'c.title'],
            'certificates' => ['cert.certificate_number', 'cert.verification_code', 'u.first_name', 'u.last_name', 'c.title'],
            'announcements'=> ['a.title', 'a.content', 'u.first_name', 'u.last_name'],
            'messages'     => ['m.subject', 'm.body', 's.first_name', 's.last_name', 'r.first_name', 'r.last_name'],
            'inquiries'    => ['name', 'email', 'phone', 'subject', 'message'],
            'logs'         => ['al.action', 'al.module', 'al.description', 'al.severity', 'al.ip_address', 'u.first_name', 'u.last_name'],
            default        => [],
        };
    }

    private function entityStatusOptions(string $name): array
    {
        if (in_array($name, ['users', 'students', 'instructors'], true)) {
            return ['active' => 'Active', 'suspended' => 'Suspended', 'pending' => 'Pending'];
        }
        if ($name === 'categories') { return ['active' => 'Active', 'inactive' => 'Inactive']; }
        if (in_array($name, ['courses'], true)) { return ['draft' => 'Draft', 'published' => 'Published', 'archived' => 'Archived']; }
        if (in_array($name, ['lessons'], true)) { return ['draft' => 'Draft', 'published' => 'Published']; }
        if (in_array($name, ['assignments', 'exams'], true)) { return ['draft' => 'Draft', 'published' => 'Published', 'closed' => 'Closed']; }
        if ($name === 'enrollments') { return ['pending' => 'Pending', 'active' => 'Active', 'completed' => 'Completed', 'cancelled' => 'Cancelled']; }
        if ($name === 'payments') { return ['pending' => 'Pending', 'verified' => 'Verified', 'rejected' => 'Rejected', 'refunded' => 'Refunded']; }
        if ($name === 'certificates') { return ['active' => 'Active', 'revoked' => 'Revoked']; }
        if ($name === 'announcements') { return ['draft' => 'Draft', 'published' => 'Published']; }
        if ($name === 'inquiries') { return ['new' => 'New', 'contacted' => 'Contacted', 'closed' => 'Closed']; }
        return [];
    }

    /* ---------------------------------------------------------------------- */
    /* Generic CRUD                                                           */
    /* ---------------------------------------------------------------------- */
    public function entity(): void
    {
        $name = (string) ($_GET['entity'] ?? 'users');
        $config = $this->entities()[$name] ?? null;
        if (!$config) { abort(404, 'Unknown management section.'); }
        // A POSTed action must win over the action in the form's action URL.
        // Edit forms post to "...&action=form" with a hidden action=save; using
        // the GET value first silently re-rendered the form and lost all edits,
        // including password changes.
        $action = is_post()
            ? (string) ($_POST['action'] ?? $_GET['action'] ?? 'list')
            : (string) ($_GET['action'] ?? 'list');
        $id = $this->int('id');

        if (is_post()) { $this->csrfOrFail(); }

        if ($action === 'save' && is_post()) {
            $this->saveEntity($config, $name, $id);
            $this->go('admin/entity&entity=' . $name);
        }
        if ($action === 'delete' && is_post()) {
            if (empty($config['readonly'])) {
                $table = $config['table'];
                if (in_array($name, ['users', 'students', 'instructors'], true)) {
                    DB::query('DELETE FROM users WHERE id=?', [$id]);
                } else {
                    DB::query("DELETE FROM `$table` WHERE id=?", [$id]);
                }
                log_activity('delete', $name, 'Deleted ' . $name . ' #' . $id, 'warning');
                flash('success', 'Record deleted.');
            }
            $this->go('admin/entity&entity=' . $name);
        }

        if ($action === 'form') {
            preg_match('/FROM\s+`?\w+`?\s+(\w+)/i', $config['select'], $matches);
            $alias = $matches[1] ?? '';
            if (in_array(strtoupper($alias), ['WHERE', 'ORDER', 'GROUP', 'LIMIT', 'LEFT', 'JOIN'], true)) { $alias = ''; }
            $pk = $alias !== '' ? $alias . '.id' : 'id';
            $row = $id > 0 ? DB::one($config['select'] . ' WHERE ' . $pk . '=? LIMIT 1', [$id]) : null;
            $this->render('admin/entity-form', [
                'title' => ($row ? 'Edit ' : 'Create ') . rtrim($config['label'], 's'),
                'active' => 'admin/entity&entity=' . $name,
                'config' => $config, 'entity' => $name, 'row' => $row,
            ], 'dashboard');
            return;
        }

        $search = query_value('q');
        $status = query_value('status');
        $courseId = (int) query_value('course');
        $categoryId = (int) query_value('category');

        $where = [];
        $params = [];
        if (!empty($config['where'])) { $where[] = $config['where']; }

        [$likeClause, $likeParams] = TableQuery::search($this->entitySearchColumns($name), $search, '');
        if ($likeClause !== '') { $where[] = $likeClause; $params = array_merge($params, $likeParams); }

        $statusColumn = match ($name) {
            'users', 'students', 'instructors' => 'u.status',
            'categories' => 'course_categories.status',
            'courses' => 'c.status', 'lessons' => 'l.status',
            'assignments' => 'a.status', 'exams' => 'e.status',
            'enrollments' => 'e.status', 'payments' => 'p.status',
            'certificates' => 'cert.status', 'announcements' => 'a.status',
            'inquiries' => 'contact_inquiries.status',
            default => null,
        };
        if ($statusColumn && $status !== '') { $where[] = $statusColumn . '=?'; $params[] = $status; }

        $courseColumn = match ($name) {
            'modules' => 'm.course_id', 'lessons' => 'l.course_id',
            'materials' => 'lm.course_id', 'assignments' => 'a.course_id',
            'exams' => 'e.course_id', 'enrollments' => 'e.course_id',
            'payments' => 'p.course_id',
            default => null,
        };
        if ($courseColumn && $courseId > 0) { $where[] = $courseColumn . '=?'; $params[] = $courseId; }
        if ($name === 'courses' && $categoryId > 0) { $where[] = 'c.category_id=?'; $params[] = $categoryId; }

        $sql = $config['select'];
        if ($where) { $sql .= ' WHERE ' . implode(' AND ', $where); }
        $sql .= ' ORDER BY ' . $config['order'];
        $pagination = TableQuery::paginate($sql, $params);

        $filterFields = [
            ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Search ' . strtolower($config['label']) . '…'],
        ];
        if ($statusColumn) {
            $filterFields[] = ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => $this->entityStatusOptions($name), 'empty' => 'All statuses'];
        }
        if ($courseColumn) {
            $filterFields[] = ['name' => 'course', 'label' => 'Course', 'type' => 'select', 'options' => DB::all('SELECT id,title FROM courses ORDER BY title')];
        }
        if ($name === 'courses') {
            $filterFields[] = ['name' => 'category', 'label' => 'Category', 'type' => 'select', 'options' => DB::all('SELECT id,name AS title FROM course_categories ORDER BY name')];
        }

        $this->render('admin/entity', [
            'title' => $config['label'], 'active' => 'admin/entity&entity=' . $name,
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'filterFields' => $filterFields,
            'config' => $config, 'entity' => $name, 'search' => $search,
        ], 'dashboard');
    }

    /** Create the role-specific profile row when an account is created or re-rolled from All Users. */
    private function ensureRoleProfile(int $userId, int $roleId): void
    {
        if ($roleId === 3 && !DB::scalar('SELECT COUNT(*) FROM instructor_profiles WHERE user_id=?', [$userId])) {
            $employeeId = 'YCBN-EMP-' . $userId;
            $suffix = 2;
            while (DB::scalar('SELECT COUNT(*) FROM instructor_profiles WHERE employee_id=?', [$employeeId])) {
                $employeeId = 'YCBN-EMP-' . $userId . '-' . $suffix++;
            }
            DB::query(
                'INSERT INTO instructor_profiles (user_id, employee_id, created_at, updated_at) VALUES (?, ?, NOW(), NOW())',
                [$userId, $employeeId]
            );
        }
        if ($roleId === 4 && !DB::scalar('SELECT COUNT(*) FROM student_profiles WHERE user_id=?', [$userId])) {
            $studentId = 'YCBN-ST-' . date('Y') . '-' . $userId;
            $suffix = 2;
            while (DB::scalar('SELECT COUNT(*) FROM student_profiles WHERE student_id=?', [$studentId])) {
                $studentId = 'YCBN-ST-' . date('Y') . '-' . $userId . '-' . $suffix++;
            }
            DB::query(
                'INSERT INTO student_profiles (user_id, student_id, created_at, updated_at) VALUES (?, ?, NOW(), NOW())',
                [$userId, $studentId]
            );
        }
    }

    private function saveEntity(array $config, string $name, int $id): void
    {
        if (!empty($config['readonly'])) { abort(403); }
        $data = [];
        foreach ($config['fields'] as $field) {
            $fieldName = (string) ($field[0] ?? '');
            $type      = (string) ($field[2] ?? 'text');
            if ($type === 'file') { continue; }
            $value = $_POST[$fieldName] ?? '';
            if ($type === 'password') {
                if ($value !== '') { $data['password_hash'] = password_hash($value, PASSWORD_BCRYPT); }
                continue;
            }
            if ($type === 'datetime') { $value = str_replace('T', ' ', $value); }
            if ($type === 'number' && $value === '') { $value = 0; }
            if ($fieldName === 'email') { $value = strtolower(trim((string) $value)); }
            $data[$fieldName] = $value;
        }

        if (!empty($config['fileField']) && !empty($_FILES[$config['fileField']]['name'])) {
            $types = $config['fileTypes'] === 'images' ? config('app.uploads.images')
                : ($config['fileTypes'] === 'videos' ? ['mp4', 'webm', 'mp3', 'm4a'] : config('app.uploads.docs'));
            try {
                $path = Upload::file($_FILES[$config['fileField']], $config['fileDir'], $types);
                if ($path) { $data[$config['fileColumn'] ?? $config['fileField']] = $path; }
            } catch (\Throwable $e) {
                flash('error', $e->getMessage());
                return;
            }
        }

        $table = $config['table'];
        $studentId = $employeeId = $specialization = null;
        if (in_array($name, ['students', 'instructors'], true)) {
            $studentId = $data['student_id'] ?? null;      unset($data['student_id']);
            $employeeId = $data['employee_id'] ?? null;    unset($data['employee_id']);
            $specialization = $data['specialization'] ?? null; unset($data['specialization']);
        }

        try {
            if ($id > 0) {
                if ($data) {
                    $sql = "UPDATE `$table` SET " . implode(',', array_map(fn ($k) => "`$k`=?", array_keys($data))) . ', updated_at=NOW() WHERE id=?';
                    DB::query($sql, [...array_values($data), $id]);
                }
                if ($name === 'students' && $studentId) {
                    DB::query('UPDATE student_profiles SET student_id=?, updated_at=NOW() WHERE user_id=?', [$studentId, $id]);
                }
                if ($name === 'instructors') {
                    DB::query('UPDATE instructor_profiles SET employee_id=?, specialization=?, updated_at=NOW() WHERE user_id=?', [$employeeId, $specialization, $id]);
                }
                if ($name === 'users' && isset($data['role_id'])) {
                    $this->ensureRoleProfile($id, (int) $data['role_id']);
                }
                log_activity('update', $name, 'Updated ' . $name . ' #' . $id);
                flash('success', 'Record updated.');
            } else {
                if ($name === 'students' || $name === 'instructors') {
                    $data['role_id'] = $name === 'students' ? 4 : 3;
                    if (!isset($data['password_hash'])) { $data['password_hash'] = password_hash('Student@123', PASSWORD_BCRYPT); }
                }
                $defaultPassword = '';
                if ($name === 'users' && empty($data['password_hash'])) {
                    $defaultPassword = 'Student@123';
                    $data['password_hash'] = password_hash($defaultPassword, PASSWORD_BCRYPT);
                }
                if ($name === 'categories' && empty($data['slug'])) { $data['slug'] = str_slug($data['name'] ?? 'category'); }
                $columns = array_map(fn ($k) => "`$k`", array_keys($data));
                $sql = "INSERT INTO `$table` (" . implode(',', $columns) . ',created_at,updated_at) VALUES (' . implode(',', array_fill(0, count($data), '?')) . ',NOW(),NOW())';
                DB::query($sql, array_values($data));
                $newId = DB::connect()->lastInsertId();
                if ($name === 'students') {
                    DB::query('INSERT INTO student_profiles (user_id,student_id,created_at,updated_at) VALUES (?,?,NOW(),NOW())', [$newId, $studentId ?: ('YCBN-ST-' . date('Y') . '-' . $newId)]);
                }
                if ($name === 'instructors') {
                    DB::query('INSERT INTO instructor_profiles (user_id,employee_id,specialization,created_at,updated_at) VALUES (?,?,?,NOW(),NOW())', [$newId, $employeeId ?: ('YCBN-EMP-' . $newId), $specialization]);
                }
                if ($name === 'users') {
                    $this->ensureRoleProfile($newId, (int) ($data['role_id'] ?? 0));
                }
                log_activity('create', $name, 'Created ' . $name . ' #' . $newId);
                flash('success', 'Record created.' . ($defaultPassword ? ' Default password: ' . $defaultPassword : ''));
            }
        } catch (\Throwable $e) {
            flash('error', 'Could not save: ' . $e->getMessage());
        }
    }

    /* ---------------------------------------------------------------------- */
    /* Account access helpers                                                 */
    /* ---------------------------------------------------------------------- */
    public function passwordReset(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $entity = query_value('entity', 'users');
        if (!in_array($entity, ['users', 'students', 'instructors'], true)) { abort(403); }

        $user = DB::one('SELECT id, email FROM users WHERE id=? LIMIT 1', [$id]);
        if (!$user) { abort(404); }

        $reset = PasswordResetService::create($id, auth()->id());
        if (!empty($reset['success'])) {
            $_SESSION['admin_password_link'] = [
                'url' => $reset['url'],
                'email' => $user['email'],
                'expires_at' => $reset['expires_at'],
                'entity' => $entity,
            ];
            flash('success', 'Single-use reset link generated. Copy it and share it with the account owner.');
        } else {
            flash('error', $reset['message']);
        }
        $this->go('admin/password-link');
    }

    public function passwordLink(): void
    {
        $link = $_SESSION['admin_password_link'] ?? null;
        unset($_SESSION['admin_password_link']);
        if (!$link) {
            $this->go('admin/entity&entity=users');
        }
        $this->render('admin/password-link', [
            'title' => 'Password Reset Link',
            'active' => 'admin/entity&entity=' . $link['entity'],
            'link' => $link,
        ], 'dashboard');
    }

    public function loginUnlock(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $entity = query_value('entity', 'users');
        if (!in_array($entity, ['users', 'students', 'instructors'], true)) { abort(403); }

        $user = DB::one('SELECT id, email FROM users WHERE id=? LIMIT 1', [$id]);
        if (!$user) { abort(404); }

        DB::query('DELETE FROM login_attempts WHERE email=?', [$user['email']]);
        log_activity('update', $entity, 'Cleared failed-login lock for user #' . $id, 'warning');
        flash('success', 'Failed-login lock cleared for ' . $user['email'] . '.');
        $this->go('admin/entity&entity=' . $entity);
    }

    /* ---------------------------------------------------------------------- */
    /* Approval actions                                                       */
    /* ---------------------------------------------------------------------- */
    public function paymentAction(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        $payment = DB::one('SELECT * FROM payments WHERE id=?', [$id]);
        if (!$payment) { abort(404); }
        if ($action === 'verify') {
            DB::query('UPDATE payments SET status="verified", verified_by=?, verified_at=NOW(), receipt_number=?, updated_at=NOW() WHERE id=?', [auth()->id(), 'RCP-' . date('Y') . '-' . str_pad((string) $id, 5, '0', STR_PAD_LEFT), $id]);
            if ($payment['enrollment_id']) {
                DB::query('UPDATE enrollments SET payment_status="verified", status="active", approved_at=NOW(), approved_by=?, updated_at=NOW() WHERE id=? AND status="pending"', [auth()->id(), $payment['enrollment_id']]);
            }
            DB::query('INSERT INTO payment_transactions (payment_id,gateway,event_type,status,processed_at,created_at,updated_at) VALUES (?,"manual","verified","verified",NOW(),NOW(),NOW())', [$id]);
            DB::query('INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())', [$payment['student_id'], 'Payment verified', 'Your payment ' . $payment['reference_number'] . ' has been verified. Course access is active.', 'payment', 'student/payments']);
            log_activity('verify', 'payments', 'Verified payment ' . $payment['reference_number']);
            flash('success', 'Payment verified and enrollment activated.');
        } elseif ($action === 'reject') {
            DB::query('UPDATE payments SET status="rejected", rejection_reason=?, updated_at=NOW() WHERE id=?', [$_POST['reason'] ?? 'Reference could not be confirmed', $id]);
            DB::query('INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())', [$payment['student_id'], 'Payment rejected', 'Your payment reference could not be verified. Please check and resubmit.', 'payment', 'student/payments']);
            log_activity('reject', 'payments', 'Rejected payment ' . $payment['reference_number'], 'warning');
            flash('warning', 'Payment rejected and student notified.');
        }
        $this->go('admin/entity&entity=payments');
    }

    public function enrollmentAction(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        $enrollment = DB::one('SELECT * FROM enrollments WHERE id=?', [$id]);
        if (!$enrollment) { abort(404); }
        if ($action === 'approve') {
            DB::query('UPDATE enrollments SET status="active", approved_at=NOW(), approved_by=?, updated_at=NOW() WHERE id=?', [auth()->id(), $id]);
            DB::query('INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())', [$enrollment['student_id'], 'Enrollment approved', 'Your enrollment has been approved. You can now access the course.', 'enrollment', 'student/courses']);
            flash('success', 'Enrollment approved.');
        } elseif ($action === 'cancel') {
            DB::query('UPDATE enrollments SET status="cancelled", updated_at=NOW() WHERE id=?', [$id]);
            flash('warning', 'Enrollment cancelled.');
        } elseif ($action === 'complete') {
            DB::query('UPDATE enrollments SET status="completed", completed_at=NOW(), progress_percent=100, updated_at=NOW() WHERE id=?', [$id]);
            CertificateService::issue($id, auth()->id());
            flash('success', 'Course marked complete and certificate issued.');
        }
        log_activity($action, 'enrollments', 'Enrollment #' . $id . ' ' . $action);
        $this->go('admin/entity&entity=enrollments');
    }

    public function certificateAction(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $action = (string) ($_POST['do'] ?? '');
        if ($action === 'issue') {
            $cert = CertificateService::issue($id, auth()->id());
            flash($cert ? 'success' : 'error', $cert ? 'Certificate issued.' : 'Could not issue certificate.');
        } elseif ($action === 'revoke') {
            DB::query('UPDATE certificates SET status="revoked", revoked_at=NOW(), revoked_by=?, revoke_reason=?, updated_at=NOW() WHERE id=?', [auth()->id(), $_POST['reason'] ?? 'No reason provided', $id]);
            DB::query('INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())', [DB::scalar('SELECT student_id FROM certificates WHERE id=?', [$id]), 'Certificate revoked', 'Your certificate has been revoked. Contact the academy for details.', 'certificate', 'student/certificates']);
            log_activity('revoke', 'certificates', 'Certificate #' . $id . ' revoked', 'warning');
            flash('warning', 'Certificate revoked.');
        }
        $this->go('admin/entity&entity=certificates');
    }

    public function assignInstructor(): void
    {
        $this->csrfOrFail();
        $courseId = $this->int('course_id');
        $instructorId = $this->int('instructor_id');
        if ($courseId && $instructorId) {
            DB::query('INSERT IGNORE INTO course_instructors (course_id,instructor_id,is_lead) VALUES (?,?,0)', [$courseId, $instructorId]);
            DB::query('UPDATE courses SET instructor_id=?, updated_at=NOW() WHERE id=?', [$instructorId, $courseId]);
            DB::query('INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())', [$instructorId, 'Course assignment', 'You have been assigned to a course.', 'course', 'instructor/courses']);
            flash('success', 'Instructor assigned to course.');
        }
        $this->go('admin/entity&entity=courses');
    }

    /* ---------------------------------------------------------------------- */
    /* Announcements and messages                                             */
    /* ---------------------------------------------------------------------- */
    public function announcements(): void
    {
        if (is_post()) {
            $this->csrfOrFail();
            $id = $this->int('id');
            $data = [
                'title' => $_POST['title'] ?? '', 'content' => $_POST['content'] ?? '',
                'course_id' => $this->int('course_id') ?: null, 'type' => $_POST['type'] ?? 'general',
                'audience' => $_POST['audience'] ?? 'all', 'status' => $_POST['status'] ?? 'published',
                'published_at' => !empty($_POST['published_at']) ? str_replace('T', ' ', $_POST['published_at']) : date('Y-m-d H:i:s'),
            ];
            if ($id > 0) {
                DB::query('UPDATE announcements SET ' . implode(',', array_map(fn ($k) => "`$k`=?", array_keys($data))) . ', updated_at=NOW() WHERE id=?', [...array_values($data), $id]);
                flash('success', 'Announcement updated.');
            } else {
                $data['author_id'] = auth()->id();
                DB::query('INSERT INTO announcements (' . implode(',', array_map(fn ($k) => "`$k`", array_keys($data))) . ',created_at,updated_at) VALUES (' . implode(',', array_fill(0, count($data), '?')) . ',NOW(),NOW())', array_values($data));
                flash('success', 'Announcement published.');
            }
            $this->go('admin/announcements');
        }
        $search = query_value('q');
        $status = query_value('status');
        $audience = query_value('audience');
        $where = [];
        $params = [];
        [$clause, $likeParams] = TableQuery::search(['a.title', 'a.content', 'u.first_name', 'u.last_name'], $search, '');
        if ($clause !== '') { $where[] = $clause; $params = array_merge($params, $likeParams); }
        if ($status !== '') { $where[] = 'a.status=?'; $params[] = $status; }
        if ($audience !== '') { $where[] = 'a.audience=?'; $params[] = $audience; }
        $sql = 'SELECT a.*, CONCAT(u.first_name," ",u.last_name) AS author_name, c.title AS course_title FROM announcements a JOIN users u ON u.id=a.author_id LEFT JOIN courses c ON c.id=a.course_id';
        if ($where) { $sql .= ' WHERE ' . implode(' AND ', $where); }
        $sql .= ' ORDER BY a.id DESC';
        $pagination = TableQuery::paginate($sql, $params);
        $courses = DB::all('SELECT id,title FROM courses ORDER BY title');
        $edit = $this->int('edit') ? DB::one('SELECT * FROM announcements WHERE id=?', [$this->int('edit')]) : null;
        $this->render('admin/announcements', [
            'title' => 'Announcements', 'active' => 'admin/announcements',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Title, content or author…'],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['draft' => 'Draft', 'published' => 'Published'], 'empty' => 'All statuses', 'width' => 'w-40'],
                ['name' => 'audience', 'label' => 'Audience', 'type' => 'select', 'options' => ['all' => 'All', 'students' => 'Students', 'instructors' => 'Instructors'], 'empty' => 'All audiences', 'width' => 'w-40'],
            ],
            'courses' => $courses, 'edit' => $edit,
        ], 'dashboard');
    }

    public function messages(): void
    {
        $search = query_value('q');
        $read = query_value('read');
        $where = [];
        $params = [];
        [$clause, $likeParams] = TableQuery::search(
            ['m.subject', 'm.body', 'm.attachment_name', 's.first_name', 's.last_name', 'r.first_name', 'r.last_name'],
            $search, ''
        );
        if ($clause !== '') { $where[] = $clause; $params = array_merge($params, $likeParams); }
        if ($read === '0' || $read === '1') { $where[] = 'm.is_read=?'; $params[] = (int) $read; }
        $sql = 'SELECT m.*, CONCAT(s.first_name," ",s.last_name) AS sender_name, CONCAT(r.first_name," ",r.last_name) AS receiver_name FROM messages m JOIN users s ON s.id=m.sender_id JOIN users r ON r.id=m.receiver_id';
        if ($where) { $sql .= ' WHERE ' . implode(' AND ', $where); }
        $sql .= ' ORDER BY m.id DESC';
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/messages', [
            'title' => 'Messages', 'active' => 'admin/messages',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Subject, body, file, sender or recipient…'],
                ['name' => 'read', 'label' => 'Read status', 'type' => 'select', 'options' => ['1' => 'Read', '0' => 'Unread'], 'empty' => 'All messages', 'width' => 'w-48'],
            ],
        ], 'dashboard');
    }

    /** Read-only oversight view of a conversation. Admins cannot send or reply. */
    public function messageThread(): void
    {
        $threadId = $this->int('id');
        $thread = DB::one(
            'SELECT t.*, CONCAT(ua.first_name," ",ua.last_name) AS user_a_name,
                    CONCAT(ub.first_name," ",ub.last_name) AS user_b_name
             FROM message_threads t
             JOIN users ua ON ua.id=t.user_a_id
             JOIN users ub ON ub.id=t.user_b_id
             WHERE t.id=?',
            [$threadId]
        );
        if (!$thread) { abort(404, 'Conversation not found.'); }
        $this->render('admin/message-thread', [
            'title' => 'Conversation', 'active' => 'admin/messages',
            'thread' => $thread, 'history' => MessageThreads::history($threadId),
        ], 'dashboard');
    }

    /* ---------------------------------------------------------------------- */
    /* Reports                                                                */
    /* ---------------------------------------------------------------------- */
    public function reports(): void
    {
        $type = (string) ($_GET['type'] ?? 'enrollment');
        $from = (string) ($_GET['from'] ?? date('Y-m-01'));
        $to = (string) ($_GET['to'] ?? date('Y-m-d'));
        $courseId = $this->int('course_id');
        $status = query_value('status');
        $search = query_value('q');
        [$sql, $params, $columns] = $this->reportQuery($type, $from, $to, $courseId, $status, $search);
        $pagination = TableQuery::paginate($sql, $params);
        $courses = DB::all('SELECT id,title FROM courses ORDER BY title');
        $this->render('admin/reports', [
            'title' => 'Reports & Analytics', 'active' => 'admin/reports',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'columns' => $columns, 'types' => $this->reportTypes(), 'type' => $type,
            'from' => $from, 'to' => $to, 'courses' => $courses, 'courseId' => $courseId, 'status' => $status,
        ], 'dashboard');
    }

    private function reportTypes(): array
    {
        return [
            'students' => 'Student registration', 'enrollment' => 'Course enrollment',
            'completion' => 'Course completion', 'exams' => 'Examination performance',
            'assignments' => 'Assignment performance', 'payments' => 'Payment records',
            'revenue' => 'Revenue', 'instructors' => 'Instructor performance',
            'certificates' => 'Certificate issuance',
        ];
    }

    /**
     * Build the base SQL for a report type. Returns [sql, params, columns].
     */
    private function reportData(string $type, string $from, string $to, int $courseId, string $status): array
    {
        $params = [$from, $to];
        switch ($type) {
            case 'students':
                return ['SELECT u.id, CONCAT(u.first_name," ",u.last_name) AS name, u.email, u.phone, u.status, u.created_at FROM users u WHERE u.role_id=4 AND DATE(u.created_at) BETWEEN ? AND ? ORDER BY u.id DESC', $params,
                    ['id' => 'ID', 'name' => 'Name', 'email' => 'Email', 'phone' => 'Phone', 'status' => 'Status', 'created_at' => 'Registered']];
            case 'completion':
                return ['SELECT e.id, CONCAT(u.first_name," ",u.last_name) AS student, c.title AS course, e.progress_percent, e.status, e.completed_at FROM enrollments e JOIN users u ON u.id=e.student_id JOIN courses c ON c.id=e.course_id WHERE e.status="completed" AND DATE(e.completed_at) BETWEEN ? AND ? ORDER BY e.id DESC', $params,
                    ['id' => 'ID', 'student' => 'Student', 'course' => 'Course', 'progress_percent' => 'Progress %', 'status' => 'Status', 'completed_at' => 'Completed']];
            case 'exams':
                return ['SELECT ea.id, CONCAT(u.first_name," ",u.last_name) AS student, ex.title AS exam, c.title AS course, ea.score, ea.max_score, ea.status, ea.submitted_at FROM exam_attempts ea JOIN users u ON u.id=ea.student_id JOIN examinations ex ON ex.id=ea.exam_id JOIN courses c ON c.id=ex.course_id WHERE ea.submitted_at IS NOT NULL AND DATE(ea.submitted_at) BETWEEN ? AND ? ORDER BY ea.id DESC', $params,
                    ['id' => 'ID', 'student' => 'Student', 'exam' => 'Exam', 'course' => 'Course', 'score' => 'Score', 'max_score' => 'Max', 'status' => 'Status', 'submitted_at' => 'Submitted']];
            case 'assignments':
                return ['SELECT s.id, CONCAT(u.first_name," ",u.last_name) AS student, a.title AS assignment, c.title AS course, s.score, a.max_score, s.status, s.graded_at FROM assignment_submissions s JOIN users u ON u.id=s.student_id JOIN assignments a ON a.id=s.assignment_id JOIN courses c ON c.id=a.course_id WHERE DATE(s.submitted_at) BETWEEN ? AND ? ORDER BY s.id DESC', $params,
                    ['id' => 'ID', 'student' => 'Student', 'assignment' => 'Assignment', 'course' => 'Course', 'score' => 'Score', 'max_score' => 'Max', 'status' => 'Status', 'graded_at' => 'Graded']];
            case 'payments':
            case 'revenue':
                return ['SELECT p.id, p.reference_number, CONCAT(u.first_name," ",u.last_name) AS student, c.title AS course, p.amount, p.method, p.status, p.transaction_date FROM payments p JOIN users u ON u.id=p.student_id LEFT JOIN courses c ON c.id=p.course_id WHERE DATE(COALESCE(p.transaction_date,p.created_at)) BETWEEN ? AND ? ORDER BY p.id DESC', $params,
                    ['id' => 'ID', 'reference_number' => 'Reference', 'student' => 'Student', 'course' => 'Course', 'amount' => 'Amount', 'method' => 'Method', 'status' => 'Status', 'transaction_date' => 'Date']];
            case 'instructors':
                return ['SELECT u.id, CONCAT(u.first_name," ",u.last_name) AS instructor, ip.specialization, (SELECT COUNT(*) FROM courses c WHERE c.instructor_id=u.id) AS courses, (SELECT COUNT(DISTINCT e.student_id) FROM enrollments e JOIN courses c ON c.id=e.course_id WHERE c.instructor_id=u.id) AS students FROM users u JOIN instructor_profiles ip ON ip.user_id=u.id WHERE u.role_id=3 ORDER BY students DESC, u.id DESC', [],
                    ['id' => 'ID', 'instructor' => 'Instructor', 'specialization' => 'Specialization', 'courses' => 'Courses', 'students' => 'Students']];
            case 'certificates':
                return ['SELECT cert.id, cert.certificate_number, CONCAT(u.first_name," ",u.last_name) AS student, c.title AS course, cert.completion_date, cert.issued_at, cert.status FROM certificates cert JOIN users u ON u.id=cert.student_id JOIN courses c ON c.id=cert.course_id WHERE DATE(cert.issued_at) BETWEEN ? AND ? ORDER BY cert.id DESC', $params,
                    ['id' => 'ID', 'certificate_number' => 'Number', 'student' => 'Student', 'course' => 'Course', 'completion_date' => 'Completed', 'issued_at' => 'Issued', 'status' => 'Status']];
            default:
                $extra = '';
                if ($courseId > 0) { $extra .= ' AND e.course_id=?'; $params[] = $courseId; }
                if ($status !== '') { $extra .= ' AND e.status=?'; $params[] = $status; }
                return ['SELECT e.id, CONCAT(u.first_name," ",u.last_name) AS student, c.title AS course, e.status, e.payment_status, e.enrolled_at FROM enrollments e JOIN users u ON u.id=e.student_id JOIN courses c ON c.id=e.course_id WHERE DATE(e.enrolled_at) BETWEEN ? AND ?' . $extra . ' ORDER BY e.id DESC', $params,
                    ['id' => 'ID', 'student' => 'Student', 'course' => 'Course', 'status' => 'Status', 'payment_status' => 'Payment', 'enrolled_at' => 'Enrolled']];
        }
    }

    /** Apply the shared search/status filters to any report type. */
    private function reportQuery(string $type, string $from, string $to, int $courseId, string $status, string $search): array
    {
        [$baseSql, $params, $columns] = $this->reportData($type, $from, $to, $courseId, $status);
        $sql = 'SELECT * FROM (' . $baseSql . ') AS report_rows';
        $where = [];

        if ($status !== '' && $type !== 'enrollment') {
            $statusColumn = array_key_exists('status', $columns) ? 'report_rows.status'
                : (array_key_exists('payment_status', $columns) ? 'report_rows.payment_status' : null);
            if ($statusColumn) { $where[] = $statusColumn . '=?'; $params[] = $status; }
        }
        $searchColumns = [];
        foreach (array_keys($columns) as $key) {
            $searchColumns[] = 'report_rows.`' . str_replace('`', '', $key) . '`';
        }
        [$clause, $likeParams] = TableQuery::search($searchColumns, $search, '');
        if ($clause !== '') { $where[] = $clause; $params = array_merge($params, $likeParams); }
        if ($where) { $sql .= ' WHERE ' . implode(' AND ', $where); }
        return [$sql, $params, $columns];
    }

    /** Browser-friendly preview of the same filtered report used for exports. */
    public function reportPreview(): void
    {
        $type = (string) ($_GET['type'] ?? 'enrollment');
        $from = (string) ($_GET['from'] ?? date('Y-m-01'));
        $to = (string) ($_GET['to'] ?? date('Y-m-d'));
        $courseId = $this->int('course_id');
        $status = query_value('status');
        $search = query_value('q');

        [$sql, $params, $columns] = $this->reportQuery($type, $from, $to, $courseId, $status, $search);
        $allRows = DB::all($sql, $params);
        $truncated = count($allRows) > 500;
        $rows = $truncated ? array_slice($allRows, 0, 500) : $allRows;

        $filters = [
            'r' => 'admin/report-download', 'type' => $type, 'from' => $from,
            'to' => $to, 'course_id' => $courseId, 'status' => $status, 'q' => $search,
        ];
        $back = $filters;
        $back['r'] = 'admin/reports';

        $this->render('admin/report-preview', [
            'title' => 'Preview: ' . ($this->reportTypes()[$type] ?? 'Report'),
            'rows' => $rows, 'columns' => $columns, 'truncated' => $truncated,
            'total' => count($allRows), 'typeLabel' => $this->reportTypes()[$type] ?? 'Report',
            'from' => $from, 'to' => $to, 'status' => $status, 'search' => $search,
            'courseId' => $courseId, 'courses' => DB::all('SELECT id,title FROM courses ORDER BY title'),
            'downloadQuery' => http_build_query($filters),
            'backQuery' => http_build_query($back),
        ], 'preview');
    }

    public function reportDownload(): void
    {
        $type = (string) ($_GET['type'] ?? 'enrollment');
        $from = (string) ($_GET['from'] ?? date('Y-m-01'));
        $to = (string) ($_GET['to'] ?? date('Y-m-d'));
        $courseId = $this->int('course_id');
        $status = query_value('status');
        $search = query_value('q');
        $format = (string) ($_GET['format'] ?? 'csv');
        [$sql, $params, $columns] = $this->reportQuery($type, $from, $to, $courseId, $status, $search);
        $rows = DB::all($sql, $params);
        $name = 'academy-' . $type . '-' . date('Ymd');

        if ($format === 'pdf') {
            $pdf = new Pdf(false);
            $pdf->setTitle($name);
            $pdf->text(40, 800, config('app.name'), 20, [2, 132, 199], 'F2');
            $pdf->text(40, 782, ucfirst($type) . ' report  |  ' . $from . ' to ' . $to, 10, [100, 116, 139]);
            $pdf->line(40, 774, 555, 774, [29, 95, 232], 1);
            $y = 756;
            $x = 42;
            foreach ($columns as $label) { $pdf->text($x, $y, strtoupper(substr($label, 0, 16)), 8, [71, 85, 105], 'F2'); $x += 85; }
            $y -= 16;
            foreach ($rows as $row) {
                if ($y < 40) {
                    $pdf->addPage(); $y = 800;
                    foreach ($columns as $label) { $pdf->text($x = 42, $y, strtoupper(substr($label, 0, 16)), 8, [71, 85, 105], 'F2'); $x += 85; }
                    $y -= 16;
                }
                $x = 42;
                foreach ($columns as $key => $label) {
                    $value = (string) ($row[$key] ?? '');
                    $pdf->text($x, $y, substr($value, 0, 25), 8, [30, 41, 59]);
                    $x += 85;
                }
                $y -= 14;
            }
            log_activity('export', 'reports', 'PDF report: ' . $type);
            $pdf->download($name . '.pdf');
        }

        while (ob_get_level()) { ob_end_clean(); }
        header('Content-Type: text/csv; charset=utf-8');
        header('Content-Disposition: attachment; filename="' . $name . '.csv"');
        $out = fopen('php://output', 'w');
        fputcsv($out, array_values($columns));
        foreach ($rows as $row) {
            fputcsv($out, array_map(static fn ($key) => $row[$key] ?? '', array_keys($columns)));
        }
        fclose($out);
        log_activity('export', 'reports', 'CSV report: ' . $type);
        exit;
    }

    /* ---------------------------------------------------------------------- */
    /* Settings and system                                                    */
    /* ---------------------------------------------------------------------- */
    public function content(): void
    {
        $keys = ['site_name', 'site_tagline', 'site_email', 'site_phone', 'site_address', 'about_text', 'payment_instructions', 'facebook_url', 'twitter_url', 'linkedin_url'];
        $placeholders = implode(',', array_fill(0, count($keys), '?'));
        $settings = DB::all("SELECT * FROM academy_settings WHERE `key` IN ($placeholders) ORDER BY `group`, id", $keys);
        $this->render('admin/content', ['title' => 'Website Content', 'active' => 'admin/content', 'settings' => $settings], 'dashboard');
    }

    public function settings(): void
    {
        $settings = DB::all('SELECT * FROM academy_settings ORDER BY `group`, id');
        $this->render('admin/settings', ['title' => 'System Settings', 'active' => 'admin/settings', 'settings' => $settings], 'dashboard');
    }

    public function settingsSave(): void
    {
        $this->csrfOrFail();
        foreach ($_POST as $key => $value) {
            if ($key === '_token' || !is_string($value)) { continue; }
            DB::query('UPDATE academy_settings SET `value`=?, updated_at=NOW() WHERE `key`=?', [$value, $key]);
        }
        log_activity('update', 'settings', 'Academy settings updated');
        flash('success', 'Settings saved.');
        $this->go(($_POST['return'] ?? '') === 'content' ? 'admin/content' : 'admin/settings');
    }

    public function logs(): void
    {
        $search = query_value('q');
        $severity = query_value('severity');
        $where = [];
        $params = [];
        [$clause, $likeParams] = TableQuery::search(
            ['al.action', 'al.module', 'al.description', 'al.severity', 'al.ip_address', 'u.first_name', 'u.last_name'],
            $search, ''
        );
        if ($clause !== '') { $where[] = $clause; $params = array_merge($params, $likeParams); }
        if ($severity !== '') { $where[] = 'al.severity=?'; $params[] = $severity; }
        $sql = 'SELECT al.*, CONCAT(u.first_name," ",u.last_name) AS user_name FROM activity_logs al LEFT JOIN users u ON u.id=al.user_id';
        if ($where) { $sql .= ' WHERE ' . implode(' AND ', $where); }
        $sql .= ' ORDER BY al.id DESC';
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('admin/logs', [
            'title' => 'Activity Logs', 'active' => 'admin/logs',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Action, module, description or user…'],
                ['name' => 'severity', 'label' => 'Severity', 'type' => 'select', 'options' => ['info' => 'Info', 'warning' => 'Warning', 'error' => 'Error'], 'empty' => 'All severities', 'width' => 'w-48'],
            ],
        ], 'dashboard');
    }

    public function permissions(): void
    {
        $roles = DB::all('SELECT * FROM roles ORDER BY id');
        $search = query_value('q');
        $where = '';
        $params = [];
        [$clause, $likeParams] = TableQuery::search(['name', 'module', 'slug'], $search, '');
        if ($clause !== '') { $where = ' WHERE ' . $clause; $params = $likeParams; }
        $pagination = TableQuery::paginate('SELECT * FROM permissions' . $where . ' ORDER BY module, id', $params);
        $permissions = $pagination['rows'];
        $granted = [];
        foreach (DB::all('SELECT role_id, permission_id FROM role_permissions') as $row) {
            $granted[$row['role_id']][$row['permission_id']] = true;
        }
        $this->render('admin/permissions', [
            'title' => 'Roles & Permissions', 'active' => 'admin/permissions',
            'roles' => $roles, 'permissions' => $permissions, 'granted' => $granted,
            'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search permissions', 'type' => 'text', 'placeholder' => 'Name, slug or module…'],
            ],
        ], 'dashboard');
    }
}
