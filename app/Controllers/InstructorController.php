<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;
use App\Core\Upload;
use App\Services\CertificateService;
use App\Services\MessageAttachments;
use App\Services\MessageThreads;

final class InstructorController extends Controller
{
    private function courseIds(): array
    {
        $id = auth()->id();
        $rows = DB::all(
            'SELECT DISTINCT c.id FROM courses c
             LEFT JOIN course_instructors ci ON ci.course_id=c.id
             WHERE c.instructor_id=? OR ci.instructor_id=?',
            [$id, $id]
        );
        return array_map(static fn ($row) => (int) $row['id'], $rows);
    }

    private function ownsCourse(int $courseId): bool
    {
        return in_array($courseId, $this->courseIds(), true);
    }

    private function guardCourse(int $courseId): void
    {
        if (!$this->ownsCourse($courseId)) { abort(403, 'This course is not assigned to you.'); }
    }

    /** Shared search/select filters for instructor tables. */
    private function filtered(string $sql, array $params, array $searchColumns, array $selectFilters = []): array
    {
        foreach ($selectFilters as $key => $definition) {
            if (isset($definition['allowed']) && !in_array((int) query_value($key), $definition['allowed'], true)) {
                unset($selectFilters[$key]);
            }
        }
        return TableQuery::where($sql, $params, $searchColumns, $selectFilters);
    }

    /** Field definitions shared by the filter component. */
    private function filterFields(array $courses = [], bool $withCourse = true, array $statusOptions = []): array
    {
        $fields = [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Search records…']];
        if ($withCourse) {
            $fields[] = ['name' => 'course', 'label' => 'Course', 'type' => 'select', 'options' => $courses];
        }
        if ($statusOptions) {
            $fields[] = ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => $statusOptions, 'empty' => 'All statuses', 'width' => 'w-44'];
        }
        return $fields;
    }

    public function dashboard(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $stats = [
            'courses' => count($ids),
            'students' => $ids ? (int) DB::scalar("SELECT COUNT(DISTINCT student_id) FROM enrollments WHERE course_id IN ($in)", $ids) : 0,
            'lessons' => $ids ? (int) DB::scalar("SELECT COUNT(*) FROM lessons WHERE course_id IN ($in)", $ids) : 0,
            'pending_grades' => $ids ? (int) DB::scalar("SELECT COUNT(*) FROM assignment_submissions s JOIN assignments a ON a.id=s.assignment_id WHERE a.course_id IN ($in) AND s.status IN ('submitted','under_review')", $ids) : 0,
        ];
        $submissions = $ids ? DB::all(
            "SELECT s.*, a.title AS assignment_title, c.title AS course_title,
                    CONCAT(u.first_name,' ',u.last_name) AS student_name
             FROM assignment_submissions s JOIN assignments a ON a.id=s.assignment_id
             JOIN courses c ON c.id=a.course_id JOIN users u ON u.id=s.student_id
             WHERE a.course_id IN ($in) ORDER BY s.submitted_at DESC LIMIT 6",
            $ids
        ) : [];
        $courses = $ids ? DB::all(
            "SELECT c.*, (SELECT COUNT(*) FROM enrollments e WHERE e.course_id=c.id) AS students
             FROM courses c WHERE c.id IN ($in) ORDER BY c.id DESC LIMIT 6",
            $ids
        ) : [];
        $messages = DB::all(
            'SELECT m.*, CONCAT(u.first_name," ",u.last_name) AS sender_name FROM messages m JOIN users u ON u.id=m.sender_id
             WHERE m.receiver_id=? ORDER BY m.id DESC LIMIT 5',
            [auth()->id()]
        );
        $this->render('instructor/dashboard', [
            'title' => 'Instructor Dashboard', 'active' => 'instructor/dashboard',
            'stats' => $stats, 'submissions' => $submissions, 'courses' => $courses, 'messages' => $messages,
        ], 'dashboard');
    }

    public function courses(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT c.*, cat.name AS category_name,
                       (SELECT COUNT(*) FROM course_modules m WHERE m.course_id=c.id) AS module_count,
                       (SELECT COUNT(*) FROM lessons l WHERE l.course_id=c.id) AS lesson_count,
                       (SELECT COUNT(*) FROM enrollments e WHERE e.course_id=c.id) AS students
                FROM courses c LEFT JOIN course_categories cat ON cat.id=c.category_id
                WHERE c.id IN ($in) ORDER BY c.id DESC";
        [$sql, $params] = $this->filtered(
            $sql, $ids,
            ['c.title', 'c.code', 'c.subtitle', 'c.description', 'cat.name'],
            ['category' => ['column' => 'c.category_id'],
             'status' => ['column' => 'c.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $categories = DB::all('SELECT * FROM course_categories WHERE status="active" ORDER BY sort_order');
        $this->render('instructor/courses', [
            'title' => 'My Courses', 'active' => 'instructor/courses',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'categories' => $categories,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Title, code or category…'],
                ['name' => 'category', 'label' => 'Category', 'type' => 'select', 'options' => $categories, 'option_label' => 'name'],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['draft' => 'Draft', 'published' => 'Published', 'archived' => 'Archived'], 'empty' => 'All statuses', 'width' => 'w-44'],
            ],
        ], 'dashboard');
    }

    public function courseForm(): void
    {
        $id = $this->int('id');
        $course = null;
        if ($id > 0) {
            $this->guardCourse($id);
            $course = DB::one('SELECT * FROM courses WHERE id=?', [$id]);
        }
        $categories = DB::all('SELECT * FROM course_categories WHERE status="active" ORDER BY sort_order');
        $this->render('instructor/course-form', [
            'title' => $course ? 'Edit Course' : 'Create Course', 'active' => 'instructor/courses',
            'course' => $course, 'categories' => $categories,
        ], 'dashboard');
    }

    public function courseSave(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        if ($id > 0) { $this->guardCourse($id); }
        $data = $this->validate([
            'title' => 'required|min:4|max:200',
            'code' => 'required|max:40',
            'category_id' => 'required|integer',
            'duration_hours' => 'required|integer',
            'price' => 'required|numeric',
        ]);
        if (!$data) { $this->go('instructor/course-form' . ($id ? '&id=' . $id : '')); }
        $thumbnail = Upload::file($_FILES['thumbnail'] ?? [], 'thumbnails', config('app.uploads.images'));
        $fields = [
            'category_id' => $data['category_id'], 'code' => strtoupper($data['code']),
            'title' => $data['title'], 'slug' => str_slug($data['title']) . '-' . ($id ?: 'new'),
            'subtitle' => $_POST['subtitle'] ?? '', 'description' => $_POST['description'] ?? '',
            'objectives' => $_POST['objectives'] ?? '', 'requirements' => $_POST['requirements'] ?? '',
            'duration_hours' => $data['duration_hours'], 'price' => $data['price'],
            'old_price' => !empty($_POST['old_price']) ? $_POST['old_price'] : null,
            'level' => $_POST['level'] ?? 'all_levels', 'language' => $_POST['language'] ?? 'English',
            'max_students' => !empty($_POST['max_students']) ? $_POST['max_students'] : null,
            'completion_rule' => $_POST['completion_rule'] ?? 80,
            'status' => $_POST['status'] ?? 'draft', 'featured' => !empty($_POST['featured']) ? 1 : 0,
        ];
        if ($thumbnail) { $fields['thumbnail'] = $thumbnail; }
        if ($id > 0) {
            unset($fields['slug']);
            DB::query(
                'UPDATE courses SET ' . implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields))) . ', updated_at=NOW() WHERE id=?',
                [...array_values($fields), $id]
            );
            flash('success', 'Course updated.');
        } else {
            $fields['instructor_id'] = auth()->id();
            $fields['slug'] = str_slug($data['title']) . '-' . bin2hex(random_bytes(3));
            DB::query(
                'INSERT INTO courses (' . implode(',', array_map(fn ($k) => "`$k`", array_keys($fields))) . ',created_at,updated_at)
                 VALUES (' . implode(',', array_fill(0, count($fields), '?')) . ',NOW(),NOW())',
                array_values($fields)
            );
            $newId = DB::connect()->lastInsertId();
            DB::query('INSERT INTO course_instructors (course_id,instructor_id,is_lead) VALUES (?,?,1)', [$newId, auth()->id()]);
            flash('success', 'Course created. Add modules and lessons next.');
        }
        log_activity('save', 'courses', 'Instructor saved a course');
        $this->go('instructor/courses');
    }

    public function modules(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT m.*, c.title AS course_title,
                       (SELECT COUNT(*) FROM lessons l WHERE l.module_id=m.id) AS lesson_count
                FROM course_modules m JOIN courses c ON c.id=m.course_id
                WHERE m.course_id IN ($in) ORDER BY c.title, m.sort_order, m.id";
        [$sql, $params] = $this->filtered(
            $sql, $ids, ['m.title', 'm.description', 'c.title'],
            ['course' => ['column' => 'm.course_id', 'allowed' => $ids]]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/modules', [
            'title' => 'Course Modules', 'active' => 'instructor/modules',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => $this->filterFields($courses),
        ], 'dashboard');
    }

    public function moduleSave(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $courseId = $this->int('course_id');
        $this->guardCourse($courseId);
        if ($id > 0) {
            $module = DB::one('SELECT * FROM course_modules WHERE id=?', [$id]);
            if (!$module || !$this->ownsCourse((int) $module['course_id'])) { abort(403); }
        }
        $title = trim((string) ($_POST['title'] ?? ''));
        if ($title === '') { flash('error', 'Module title is required.'); $this->go('instructor/modules'); }
        if ($id > 0) {
            DB::query('UPDATE course_modules SET title=?, description=?, sort_order=?, updated_at=NOW() WHERE id=?', [$title, $_POST['description'] ?? '', $this->int('sort_order'), $id]);
        } else {
            DB::query('INSERT INTO course_modules (course_id,title,description,sort_order,created_at,updated_at) VALUES (?,?,?,?,NOW(),NOW())', [$courseId, $title, $_POST['description'] ?? '', $this->int('sort_order')]);
        }
        flash('success', 'Module saved.');
        $this->go('instructor/modules');
    }

    public function lessons(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT l.*, c.title AS course_title, m.title AS module_title
                FROM lessons l JOIN courses c ON c.id=l.course_id JOIN course_modules m ON m.id=l.module_id
                WHERE l.course_id IN ($in) ORDER BY l.course_id, l.module_id, l.sort_order, l.id";
        [$sql, $params] = $this->filtered(
            $sql, $ids,
            ['l.title', 'l.slug', 'l.description', 'c.title', 'm.title'],
            ['course' => ['column' => 'l.course_id', 'allowed' => $ids],
             'status' => ['column' => 'l.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/lessons', [
            'title' => 'Lessons', 'active' => 'instructor/lessons',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => $this->filterFields($courses, true, ['draft' => 'Draft', 'published' => 'Published']),
        ], 'dashboard');
    }

    public function lessonForm(): void
    {
        $id = $this->int('id');
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $lesson = null;
        if ($id > 0) {
            $lesson = DB::one('SELECT * FROM lessons WHERE id=?', [$id]);
            if (!$lesson || !$this->ownsCourse((int) $lesson['course_id'])) { abort(403); }
        }
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $modules = $ids ? DB::all("SELECT id,course_id,title FROM course_modules WHERE course_id IN ($in) ORDER BY course_id,sort_order", $ids) : [];
        $this->render('instructor/lesson-form', [
            'title' => $lesson ? 'Edit Lesson' : 'Create Lesson', 'active' => 'instructor/lessons',
            'lesson' => $lesson, 'courses' => $courses, 'modules' => $modules,
        ], 'dashboard');
    }

    public function lessonSave(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $courseId = $this->int('course_id');
        $moduleId = $this->int('module_id');
        $this->guardCourse($courseId);
        if ($moduleId && !DB::scalar('SELECT COUNT(*) FROM course_modules WHERE id=? AND course_id=?', [$moduleId, $courseId])) {
            flash('error', 'Select a module belonging to this course.');
            $this->go('instructor/lesson-form');
        }
        $title = trim((string) ($_POST['title'] ?? ''));
        if ($title === '') { flash('error', 'Lesson title is required.'); $this->go('instructor/lesson-form'); }
        $video = Upload::file($_FILES['video_file'] ?? [], 'materials', ['mp4', 'webm', 'ogg', 'mp3', 'm4a'], 100 * 1024 * 1024);
        $fields = [
            'course_id' => $courseId, 'module_id' => $moduleId, 'title' => $title,
            'slug' => str_slug($title) . '-' . bin2hex(random_bytes(3)),
            'description' => $_POST['description'] ?? '', 'content' => $_POST['content'] ?? '',
            'video_url' => $_POST['video_url'] ?? '', 'duration_minutes' => $this->int('duration_minutes'),
            'sort_order' => $this->int('sort_order'), 'is_preview' => !empty($_POST['is_preview']) ? 1 : 0,
            'available_from' => !empty($_POST['available_from']) ? date('Y-m-d H:i:s', strtotime($_POST['available_from'])) : null,
            'status' => $_POST['status'] ?? 'published',
        ];
        if ($video) { $fields['video_file'] = $video; }
        if ($id > 0) {
            $lesson = DB::one('SELECT * FROM lessons WHERE id=?', [$id]);
            if (!$lesson || !$this->ownsCourse((int) $lesson['course_id'])) { abort(403); }
            unset($fields['slug']);
            DB::query(
                'UPDATE lessons SET ' . implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields))) . ', updated_at=NOW() WHERE id=?',
                [...array_values($fields), $id]
            );
        } else {
            DB::query(
                'INSERT INTO lessons (' . implode(',', array_map(fn ($k) => "`$k`", array_keys($fields))) . ',created_at,updated_at)
                 VALUES (' . implode(',', array_fill(0, count($fields), '?')) . ',NOW(),NOW())',
                array_values($fields)
            );
        }
        flash('success', 'Lesson saved.');
        $this->go('instructor/lessons');
    }

    public function materials(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT lm.*, l.title AS lesson_title, c.title AS course_title FROM learning_materials lm
                JOIN lessons l ON l.id=lm.lesson_id JOIN courses c ON c.id=lm.course_id
                WHERE lm.course_id IN ($in) ORDER BY lm.id DESC";
        [$sql, $params] = $this->filtered(
            $sql, $ids, ['lm.title', 'lm.type', 'l.title', 'c.title'],
            ['course' => ['column' => 'lm.course_id', 'allowed' => $ids],
             'type' => ['column' => 'lm.type', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $lessons = $ids ? DB::all(
            "SELECT l.id, l.title, c.title AS course_title FROM lessons l JOIN courses c ON c.id=l.course_id
             WHERE l.course_id IN ($in) ORDER BY c.title, l.sort_order",
            $ids
        ) : [];
        $this->render('instructor/materials', [
            'title' => 'Learning Materials', 'active' => 'instructor/materials',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'lessons' => $lessons,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Title or lesson…'],
                ['name' => 'course', 'label' => 'Course', 'type' => 'select', 'options' => $courses],
                ['name' => 'type', 'label' => 'Type', 'type' => 'select', 'options' => ['pdf' => 'PDF', 'ppt' => 'PowerPoint', 'document' => 'Document', 'audio' => 'Audio', 'video' => 'Video', 'link' => 'Link'], 'empty' => 'All types', 'width' => 'w-40'],
            ],
        ], 'dashboard');
    }

    public function materialUpload(): void
    {
        $this->csrfOrFail();
        $lessonId = $this->int('lesson_id');
        $lesson = DB::one('SELECT * FROM lessons WHERE id=?', [$lessonId]);
        if (!$lesson || !$this->ownsCourse((int) $lesson['course_id'])) { abort(403); }
        $title = trim((string) ($_POST['title'] ?? ''));
        if ($title === '') { flash('error', 'Material title is required.'); $this->go('instructor/materials'); }
        $type = $_POST['type'] ?? 'pdf';
        $file = in_array($type, ['link', 'video'], true) ? null
            : Upload::file($_FILES['file'] ?? [], 'materials', array_merge(config('app.uploads.docs'), ['mp4', 'mp3']));
        if (!$file && empty($_POST['external_url'])) { flash('error', 'Upload a file or provide an external URL.'); $this->go('instructor/materials'); }
        DB::query(
            'INSERT INTO learning_materials (lesson_id,course_id,title,type,file_path,external_url,downloadable,sort_order,created_at,updated_at)
             VALUES (?,?,?,?,?,?,?,?,NOW(),NOW())',
            [$lessonId, $lesson['course_id'], $title, $type, $file, $_POST['external_url'] ?? '', !empty($_POST['downloadable']) ? 1 : 0, $this->int('sort_order')]
        );
        flash('success', 'Learning material added.');
        $this->go('instructor/materials');
    }

    public function assignments(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT a.*, c.title AS course_title,
                       (SELECT COUNT(*) FROM assignment_submissions s WHERE s.assignment_id=a.id) AS submissions,
                       (SELECT COUNT(*) FROM assignment_submissions s WHERE s.assignment_id=a.id AND s.status IN ('submitted','under_review')) AS ungraded
                FROM assignments a JOIN courses c ON c.id=a.course_id
                WHERE a.course_id IN ($in) ORDER BY a.due_date ASC, a.id DESC";
        [$sql, $params] = $this->filtered(
            $sql, $ids, ['a.title', 'a.description', 'a.instructions', 'c.title'],
            ['course' => ['column' => 'a.course_id', 'allowed' => $ids],
             'status' => ['column' => 'a.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/assignments', [
            'title' => 'Assignments', 'active' => 'instructor/assignments',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => $this->filterFields($courses, true, ['draft' => 'Draft', 'published' => 'Published', 'closed' => 'Closed']),
        ], 'dashboard');
    }

    public function assignmentForm(): void
    {
        $id = $this->int('id');
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $assignment = null;
        if ($id > 0) {
            $assignment = DB::one('SELECT * FROM assignments WHERE id=?', [$id]);
            if (!$assignment || !$this->ownsCourse((int) $assignment['course_id'])) { abort(403); }
        }
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $rubrics = $ids ? DB::all("SELECT id,title,course_id FROM grading_rubrics WHERE status=\"published\" AND course_id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/assignment-form', [
            'title' => $assignment ? 'Edit Assignment' : 'Create Assignment', 'active' => 'instructor/assignments',
            'assignment' => $assignment, 'courses' => $courses, 'rubrics' => $rubrics,
        ], 'dashboard');
    }

    public function assignmentSave(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $courseId = $this->int('course_id');
        $this->guardCourse($courseId);
        $title = trim((string) ($_POST['title'] ?? ''));
        if ($title === '') { flash('error', 'Assignment title is required.'); $this->go('instructor/assignment-form'); }
        $fields = [
            'course_id' => $courseId, 'title' => $title,
            'description' => $_POST['description'] ?? '', 'instructions' => $_POST['instructions'] ?? '',
            'due_date' => !empty($_POST['due_date']) ? $_POST['due_date'] : null,
            'max_score' => !empty($_POST['max_score']) ? $_POST['max_score'] : 100,
            'rubric_id' => $this->int('rubric_id') ?: null,
            'allowed_extensions' => !empty($_POST['allowed_extensions']) ? $_POST['allowed_extensions'] : 'pdf,doc,docx',
            'max_file_size' => $this->int('max_file_size') ?: 15728640,
            'allow_late' => !empty($_POST['allow_late']) ? 1 : 0,
            'status' => $_POST['status'] ?? 'published',
            'instructor_id' => auth()->id(),
        ];
        if ($id > 0) {
            $existing = DB::one('SELECT * FROM assignments WHERE id=?', [$id]);
            if (!$existing || !$this->ownsCourse((int) $existing['course_id'])) { abort(403); }
            DB::query('UPDATE assignments SET ' . implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields))) . ', updated_at=NOW() WHERE id=?', [...array_values($fields), $id]);
        } else {
            DB::query(
                'INSERT INTO assignments (' . implode(',', array_map(fn ($k) => "`$k`", array_keys($fields))) . ',created_at,updated_at)
                 VALUES (' . implode(',', array_fill(0, count($fields), '?')) . ',NOW(),NOW())',
                array_values($fields)
            );
        }
        flash('success', 'Assignment saved.');
        $this->go('instructor/assignments');
    }

    public function submissions(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT s.*, a.title AS assignment_title, a.max_score, c.title AS course_title,
                       CONCAT(u.first_name,' ',u.last_name) AS student_name, sp.student_id
                FROM assignment_submissions s JOIN assignments a ON a.id=s.assignment_id
                JOIN courses c ON c.id=a.course_id JOIN users u ON u.id=s.student_id
                LEFT JOIN student_profiles sp ON sp.user_id=u.id
                WHERE a.course_id IN ($in) ORDER BY s.submitted_at DESC, s.id DESC";
        [$sql, $params] = $this->filtered(
            $sql, $ids,
            ['s.comment', 'a.title', 'c.title', 'u.first_name', 'u.last_name', 'sp.student_id'],
            ['course' => ['column' => 'a.course_id', 'allowed' => $ids],
             'status' => ['column' => 's.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/submissions', [
            'title' => 'Student Submissions', 'active' => 'instructor/submissions',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => $this->filterFields($courses, true, [
                'submitted' => 'Submitted', 'under_review' => 'Under review', 'graded' => 'Graded', 'late' => 'Late',
            ]),
        ], 'dashboard');
    }

    public function grade(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $submission = DB::one('SELECT * FROM assignment_submissions WHERE id=?', [$id]);
        if (!$submission) { abort(404); }
        $assignment = DB::one('SELECT * FROM assignments WHERE id=?', [$submission['assignment_id']]);
        if (!$assignment || !$this->ownsCourse((int) $assignment['course_id'])) { abort(403); }
        $score = min((float) ($_POST['score'] ?? 0), (float) $assignment['max_score']);
        DB::begin();
        try {
            DB::one('SELECT id FROM assignment_submissions WHERE id=? FOR UPDATE', [$id]);
            DB::query(
                'UPDATE assignment_submissions SET score=?, feedback=?, status="graded", graded_by=?, graded_at=NOW(), updated_at=NOW() WHERE id=?',
                [$score, $_POST['feedback'] ?? '', auth()->id(), $id]
            );
            DB::query(
                'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                [$submission['student_id'], 'Assignment graded', 'Your submission for ' . $assignment['title'] . ' has been graded.', 'grade', 'student/results']
            );
            DB::commit();
        } catch (\Throwable $e) {
            DB::rollback();
            flash('error', 'Could not save the grade. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.'));
            $this->go('instructor/submissions');
        }
        flash('success', 'Submission graded and student notified.');
        $this->go('instructor/submissions');
    }

    public function exams(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT e.*, c.title AS course_title, (SELECT COUNT(*) FROM exam_questions q WHERE q.exam_id=e.id) AS question_count
                FROM examinations e JOIN courses c ON c.id=e.course_id
                WHERE e.course_id IN ($in) ORDER BY e.id DESC";
        [$sql, $params] = $this->filtered(
            $sql, $ids, ['e.title', 'e.description', 'e.instructions', 'c.title'],
            ['course' => ['column' => 'e.course_id', 'allowed' => $ids],
             'status' => ['column' => 'e.status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/exams', [
            'title' => 'Examinations', 'active' => 'instructor/exams',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => $this->filterFields($courses, true, ['draft' => 'Draft', 'published' => 'Published', 'closed' => 'Closed']),
        ], 'dashboard');
    }

    public function examForm(): void
    {
        $id = $this->int('id');
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $exam = null;
        if ($id > 0) {
            $exam = DB::one('SELECT * FROM examinations WHERE id=?', [$id]);
            if (!$exam || !$this->ownsCourse((int) $exam['course_id'])) { abort(403); }
        }
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/exam-form', [
            'title' => $exam ? 'Edit Examination' : 'Create Examination', 'active' => 'instructor/exams',
            'exam' => $exam, 'courses' => $courses,
        ], 'dashboard');
    }

    public function examSave(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $courseId = $this->int('course_id');
        $this->guardCourse($courseId);
        $title = trim((string) ($_POST['title'] ?? ''));
        if ($title === '') { flash('error', 'Examination title is required.'); $this->go('instructor/exam-form'); }
        $fields = [
            'course_id' => $courseId, 'title' => $title,
            'description' => $_POST['description'] ?? '', 'instructions' => $_POST['instructions'] ?? '',
            'duration_minutes' => $this->int('duration_minutes') ?: 60,
            'pass_score' => !empty($_POST['pass_score']) ? $_POST['pass_score'] : 50,
            'max_score' => !empty($_POST['max_score']) ? $_POST['max_score'] : 100,
            'max_attempts' => $this->int('max_attempts') ?: 1,
            'randomize_questions' => !empty($_POST['randomize_questions']) ? 1 : 0,
            'randomize_options' => !empty($_POST['randomize_options']) ? 1 : 0,
            'prevent_duplicate' => !empty($_POST['prevent_duplicate']) ? 1 : 0,
            'auto_submit' => !empty($_POST['auto_submit']) ? 1 : 0,
            'status' => $_POST['status'] ?? 'published', 'instructor_id' => auth()->id(),
        ];
        if ($id > 0) {
            $existing = DB::one('SELECT * FROM examinations WHERE id=?', [$id]);
            if (!$existing || !$this->ownsCourse((int) $existing['course_id'])) { abort(403); }
            DB::query('UPDATE examinations SET ' . implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields))) . ', updated_at=NOW() WHERE id=?', [...array_values($fields), $id]);
        } else {
            DB::query(
                'INSERT INTO examinations (' . implode(',', array_map(fn ($k) => "`$k`", array_keys($fields))) . ',created_at,updated_at)
                 VALUES (' . implode(',', array_fill(0, count($fields), '?')) . ',NOW(),NOW())',
                array_values($fields)
            );
            $id = DB::connect()->lastInsertId();
        }
        flash('success', 'Examination saved. Add questions next.');
        $this->go('instructor/questions&exam=' . $id);
    }

    public function questions(): void
    {
        $examId = $this->int('exam');
        $exam = null;
        if ($examId > 0) {
            $exam = DB::one('SELECT * FROM examinations WHERE id=?', [$examId]);
            if ($exam && !$this->ownsCourse((int) $exam['course_id'])) { abort(403); }
        }
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $exams = $ids ? DB::all("SELECT id,title FROM examinations WHERE course_id IN ($in) ORDER BY title", $ids) : [];
        $sql = 'SELECT * FROM exam_questions WHERE exam_id=? ORDER BY sort_order, id';
        [$sql, $params] = $this->filtered($sql, [$examId > 0 ? $examId : -1], ['question', 'type', 'correct_answer']);
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('instructor/questions', [
            'title' => 'Examination Questions', 'active' => 'instructor/exams',
            'exam' => $exam, 'exams' => $exams,
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'exam', 'label' => 'Examination', 'type' => 'select', 'options' => $exams, 'empty' => 'Select examination'],
                ['name' => 'q', 'label' => 'Search questions', 'type' => 'text', 'placeholder' => 'Question text, type or answer…'],
            ],
        ], 'dashboard');
    }

    public function questionSave(): void
    {
        $this->csrfOrFail();
        if (($_POST['action'] ?? '') === 'delete') {
            $id = $this->int('id');
            $question = DB::one('SELECT q.* FROM exam_questions q WHERE q.id=?', [$id]);
            $exam = $question ? DB::one('SELECT * FROM examinations WHERE id=?', [$question['exam_id']]) : null;
            if ($exam && $this->ownsCourse((int) $exam['course_id'])) {
                DB::query('DELETE FROM exam_questions WHERE id=?', [$id]);
                flash('success', 'Question removed.');
            }
            $this->go('instructor/questions&exam=' . ($exam ? $exam['id'] : $examId));
        }
        $examId = $this->int('exam_id');
        $exam = DB::one('SELECT * FROM examinations WHERE id=?', [$examId]);
        if (!$exam || !$this->ownsCourse((int) $exam['course_id'])) { abort(403); }
        $question = trim((string) ($_POST['question'] ?? ''));
        if ($question === '') { flash('error', 'Question text is required.'); $this->go('instructor/questions&exam=' . $examId); }
        DB::query(
            'INSERT INTO exam_questions (exam_id,type,question,choices,correct_answer,matching_pairs,points,sort_order,created_at,updated_at)
             VALUES (?,?,?,?,?,?,?,?,NOW(),NOW())',
            [
                $examId, $_POST['type'] ?? 'multiple_choice', $question,
                $_POST['choices'] ?? null, $_POST['correct_answer'] ?? null, $_POST['matching_pairs'] ?? null,
                !empty($_POST['points']) ? $_POST['points'] : 1, $this->int('sort_order'),
            ]
        );
        flash('success', 'Question added.');
        $this->go('instructor/questions&exam=' . $examId);
    }

    public function students(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT e.*, c.title AS course_title, CONCAT(u.first_name,' ',u.last_name) AS student_name,
                       sp.student_id, u.email,
                       (SELECT COUNT(*) FROM lessons l WHERE l.course_id=c.id AND l.status='published') AS total_lessons,
                       (SELECT COUNT(DISTINCT lp.lesson_id) FROM lesson_progress lp WHERE lp.enrollment_id=e.id) AS done_lessons
                FROM enrollments e JOIN courses c ON c.id=e.course_id JOIN users u ON u.id=e.student_id
                LEFT JOIN student_profiles sp ON sp.user_id=u.id
                WHERE e.course_id IN ($in) ORDER BY e.progress_percent DESC, e.id DESC";
        [$sql, $params] = $this->filtered(
            $sql, $ids,
            ['u.first_name', 'u.last_name', 'u.email', 'sp.student_id', 'c.title'],
            ['course' => ['column' => 'e.course_id', 'allowed' => $ids],
             'status' => ['column' => 'e.status', 'type' => 'string'],
             'payment' => ['column' => 'e.payment_status', 'type' => 'string']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $ids ? DB::all("SELECT id,title FROM courses WHERE id IN ($in) ORDER BY title", $ids) : [];
        $this->render('instructor/students', [
            'title' => 'Students', 'active' => 'instructor/students',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Name, student ID, email or course…'],
                ['name' => 'course', 'label' => 'Course', 'type' => 'select', 'options' => $courses],
                ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'options' => ['pending' => 'Pending', 'active' => 'Active', 'completed' => 'Completed', 'cancelled' => 'Cancelled'], 'empty' => 'All statuses', 'width' => 'w-40'],
                ['name' => 'payment', 'label' => 'Payment', 'type' => 'select', 'options' => ['not_required' => 'Not required', 'pending' => 'Pending', 'verified' => 'Verified', 'refunded' => 'Refunded'], 'empty' => 'All payments', 'width' => 'w-40'],
            ],
        ], 'dashboard');
    }

    public function messages(): void
    {
        $id = auth()->id();
        if (is_post()) {
            $this->csrfOrFail();
            $threadId = $this->int('thread_id');
            try {
                $attachment = MessageAttachments::store($_FILES['attachment'] ?? []);
            } catch (\RuntimeException $e) {
                flash('error', $e->getMessage());
                $this->go('instructor/messages' . ($threadId > 0 ? '&thread=' . $threadId : ''));
            }
            $result = MessageThreads::send(
                $id,
                $this->int('receiver_id'),
                (string) ($_POST['subject'] ?? ''),
                (string) ($_POST['body'] ?? ''),
                $attachment,
                null,
                $threadId
            );
            if ($result['error'] !== '') {
                flash('error', $result['error']);
                $this->go('instructor/messages' . ($threadId > 0 ? '&thread=' . $threadId : ''));
            }
            flash('success', $threadId > 0 ? 'Reply sent.' : 'Message sent.');
            $this->go('instructor/messages&thread=' . $result['thread_id']);
        }

        $requestedThread = $this->int('thread');
        $thread = MessageThreads::forViewer($requestedThread, $id);
        if ($requestedThread > 0 && !$thread) {
            flash('error', 'That conversation is not available.');
        }
        $threads = MessageThreads::conversations($id);
        $history = $thread ? MessageThreads::history((int) $thread['id']) : [];
        if ($thread) { MessageThreads::markRead((int) $thread['id'], $id); }

        $contacts = DB::all(
            'SELECT DISTINCT u.id, CONCAT(u.first_name," ",u.last_name) AS name FROM users u
             JOIN enrollments e ON e.student_id=u.id JOIN courses c ON c.id=e.course_id
             WHERE c.instructor_id=? OR c.id IN (SELECT course_id FROM course_instructors WHERE instructor_id=?)
             ORDER BY name',
            [$id, $id]
        );
        $this->render('instructor/messages', [
            'title' => 'Messages', 'active' => 'instructor/messages',
            'pagination' => $threads['pagination'], 'conversations' => $threads['conversations'],
            'thread' => $thread, 'history' => $history,
            'otherName' => $thread ? MessageThreads::otherParty($thread, $id) : '',
            'contacts' => $contacts, 'viewerId' => $id,
        ], 'dashboard');
    }

    /** Essay answers awaiting manual grading. */
    public function examGrading(): void
    {
        $ids = $this->courseIds();
        $in = $ids ? implode(',', array_fill(0, count($ids), '?')) : '0';
        $sql = "SELECT ans.*, q.question, q.points AS max_points, q.type,
                    ex.title AS exam_title, c.title AS course_title,
                    CONCAT(u.first_name,' ',u.last_name) AS student_name,
                    ea.id AS attempt_id, ea.score AS attempt_score
             FROM exam_answers ans
             JOIN exam_questions q ON q.id=ans.question_id
             JOIN exam_attempts ea ON ea.id=ans.attempt_id
             JOIN examinations ex ON ex.id=ea.exam_id
             JOIN courses c ON c.id=ex.course_id
             JOIN users u ON u.id=ea.student_id
             WHERE q.type='essay' AND ans.is_correct IS NULL AND ex.course_id IN ($in)
             ORDER BY ans.id DESC";
        $pagination = $ids ? TableQuery::paginate($sql, $ids) : [
            'rows' => [], 'total' => 0, 'page' => 1, 'pages' => 1, 'per_page' => 15,
            'from' => 0, 'to' => 0, 'param' => 'page',
        ];
        $this->render('instructor/exam-grading', [
            'title' => 'Manual Exam Grading', 'active' => 'instructor/exams',
            'rows' => $pagination['rows'], 'pagination' => $pagination,
        ], 'dashboard');
    }

    public function gradeExamAnswer(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        $answer = DB::one(
            'SELECT ans.*, q.exam_id, q.points AS max_points, ea.student_id, ea.exam_id AS attempt_exam
             FROM exam_answers ans JOIN exam_questions q ON q.id=ans.question_id
             JOIN exam_attempts ea ON ea.id=ans.attempt_id WHERE ans.id=?',
            [$id]
        );
        if (!$answer) { abort(404); }
        $exam = DB::one('SELECT * FROM examinations WHERE id=?', [$answer['exam_id']]);
        if (!$exam || !$this->ownsCourse((int) $exam['course_id'])) { abort(403); }
        $points = max(0, min((float) ($_POST['points'] ?? 0), (float) $answer['max_points']));
        $attemptId = (int) $answer['attempt_id'];

        DB::begin();
        try {
            DB::one('SELECT id FROM exam_answers WHERE id=? FOR UPDATE', [$id]);
            DB::query('UPDATE exam_answers SET points_earned=?, is_correct=?, graded_by=?, graded_at=NOW(), updated_at=NOW() WHERE id=?', [$points, $points > 0 ? 1 : 0, auth()->id(), $id]);
            $newScore = (float) DB::scalar('SELECT COALESCE(SUM(points_earned),0) FROM exam_answers WHERE attempt_id=?', [$attemptId]);
            $remaining = (int) DB::scalar('SELECT COUNT(*) FROM exam_answers WHERE attempt_id=? AND is_correct IS NULL', [$attemptId]);
            DB::query('UPDATE exam_attempts SET score=?, status=?, updated_at=NOW() WHERE id=?', [$newScore, $remaining === 0 ? 'graded' : 'submitted', $attemptId]);
            DB::query(
                'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                [$answer['student_id'], 'Exam answer graded', 'Your essay answer for ' . $exam['title'] . ' has been graded.', 'grade', 'student/results']
            );
            DB::commit();
        } catch (\Throwable $e) {
            DB::rollback();
            flash('error', 'Could not save the grade. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.'));
            $this->go('instructor/exam-grading');
        }
        $this->refreshStudentProgress((int) $answer['student_id'], (int) $exam['course_id']);
        log_activity('grade', 'exams', 'Graded exam answer #' . $id);
        flash('success', 'Essay answer graded.');
        $this->go('instructor/exam-grading');
    }

    private function refreshStudentProgress(int $studentId, int $courseId): void
    {
        $enrollment = DB::one('SELECT * FROM enrollments WHERE student_id=? AND course_id=? AND status="active"', [$studentId, $courseId]);
        if (!$enrollment) { return; }
        $total = (int) DB::scalar('SELECT COUNT(*) FROM lessons l JOIN course_modules m ON m.id=l.module_id WHERE m.course_id=? AND l.status="published"', [$courseId]);
        $done = (int) DB::scalar('SELECT COUNT(DISTINCT lesson_id) FROM lesson_progress WHERE enrollment_id=?', [$enrollment['id']]);
        $pct = percent($done, $total);
        $passed = (int) DB::scalar(
            'SELECT COUNT(*) FROM exam_attempts ea JOIN examinations ex ON ex.id=ea.exam_id
             WHERE ex.course_id=? AND ea.student_id=? AND ea.status="graded" AND ea.score >= ex.pass_score',
            [$courseId, $studentId]
        );
        if ($total > 0 && $done === $total && $passed > 0) {
            DB::query('UPDATE enrollments SET status="completed", progress_percent=100, completed_at=NOW(), updated_at=NOW() WHERE id=?', [$enrollment['id']]);
            CertificateService::issue((int) $enrollment['id'], auth()->id());
        } else {
            DB::query('UPDATE enrollments SET progress_percent=?, updated_at=NOW() WHERE id=?', [$pct, $enrollment['id']]);
        }
    }

    public function profile(): void
    {
        $row = DB::one('SELECT u.*, ip.* FROM users u LEFT JOIN instructor_profiles ip ON ip.user_id=u.id WHERE u.id=?', [auth()->id()]);
        $this->render('instructor/profile', ['title' => 'My Profile', 'active' => 'instructor/profile', 'profile' => $row], 'dashboard');
    }

    public function profileSave(): void
    {
        $this->csrfOrFail();
        $id = auth()->id();
        $data = $this->validate([
            'first_name'     => 'required|min:2|max:80',
            'last_name'      => 'required|min:2|max:80',
            'email'          => 'required|email|max:150|unique:users,email,' . $id,
            'phone'          => 'min:7|max:30',
            'specialization' => 'max:150',
            'qualifications' => 'max:4000',
            'bio'            => 'max:4000',
        ]);
        if (!$data) { $this->go('instructor/profile'); }

        // Validator's min/max are string-length rules, so clamp the numeric value here.
        $years = (int) ($_POST['years_experience'] ?? 0);
        if ($years < 0 || $years > 60) {
            flash('error', 'Experience must be between 0 and 60 years.');
            $this->go('instructor/profile');
        }

        try {
            $avatar = Upload::file($_FILES['avatar'] ?? [], 'avatars', config('app.uploads.images'));
        } catch (\RuntimeException $e) {
            flash('error', $e->getMessage());
            $this->go('instructor/profile');
        }

        $sql = 'UPDATE users SET first_name=?, last_name=?, email=?, phone=?'
             . ($avatar ? ', avatar=?' : '') . ', updated_at=NOW() WHERE id=?';
        $params = [$data['first_name'], $data['last_name'], $data['email'], $data['phone']];
        if ($avatar) { $params[] = $avatar; }
        $params[] = $id;
        DB::query($sql, $params);

        $details = [$data['specialization'], $data['qualifications'], $data['bio'], $years];
        if (DB::scalar('SELECT COUNT(*) FROM instructor_profiles WHERE user_id=?', [$id])) {
            DB::query(
                'UPDATE instructor_profiles
                    SET specialization=?, qualifications=?, bio=?, years_experience=?, updated_at=NOW()
                  WHERE user_id=?',
                [...$details, $id]
            );
        } else {
            // Account created before profiles were enabled — create the row on first save.
            $employeeId = 'YCBN-EMP-' . $id;
            $suffix = 2;
            while (DB::scalar('SELECT COUNT(*) FROM instructor_profiles WHERE employee_id=?', [$employeeId])) {
                $employeeId = 'YCBN-EMP-' . $id . '-' . $suffix++;
            }
            DB::query(
                'INSERT INTO instructor_profiles
                    (user_id, employee_id, specialization, qualifications, bio, years_experience, created_at, updated_at)
                 VALUES (?, ?, ?, ?, ?, ?, NOW(), NOW())',
                [$id, $employeeId, ...$details]
            );
        }

        log_activity('update', 'profile', 'Instructor updated own profile');
        flash('success', 'Your profile has been updated.');
        $this->go('instructor/profile');
    }
}
