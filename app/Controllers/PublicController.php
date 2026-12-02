<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;

final class PublicController extends Controller
{
    private function publishedCoursesSql(): string
    {
        return 'SELECT c.*, cat.name AS category_name,
                       CONCAT(u.first_name," ",u.last_name) AS instructor_name
                FROM courses c
                LEFT JOIN course_categories cat ON cat.id = c.category_id
                LEFT JOIN users u ON u.id = c.instructor_id
                WHERE c.status = "published"
                ORDER BY c.featured DESC, c.id DESC';
    }

    private function publishedCourses(string $extra = '', array $params = [], string $limit = ''): array
    {
        $sql = $this->publishedCoursesSql();
        $orderPos = strripos($sql, ' ORDER BY ');
        $sql = substr($sql, 0, $orderPos) . $extra . substr($sql, $orderPos) . ' ' . $limit;
        return DB::all($sql, $params);
    }

    public function home(): void
    {
        $featured = $this->publishedCourses('', [], 'LIMIT 6');
        $categories = DB::all('SELECT * FROM course_categories WHERE status="active" ORDER BY sort_order LIMIT 9');
        $instructors = DB::all(
            'SELECT u.id, u.first_name, u.last_name, u.avatar, ip.specialization, ip.years_experience,
                    (SELECT COUNT(*) FROM courses c WHERE c.instructor_id = u.id AND c.status="published") AS course_count
             FROM users u JOIN instructor_profiles ip ON ip.user_id = u.id
             WHERE u.status="active" ORDER BY ip.years_experience DESC LIMIT 4'
        );
        $announcements = DB::all(
            'SELECT a.*, CONCAT(u.first_name," ",u.last_name) AS author_name FROM announcements a
             JOIN users u ON u.id = a.author_id
             WHERE a.status="published" ORDER BY COALESCE(a.published_at,a.created_at) DESC LIMIT 3'
        );
        $stats = [
            'students'     => (int) DB::scalar('SELECT COUNT(*) FROM users WHERE role_id=4 AND status="active"'),
            'courses'      => (int) DB::scalar('SELECT COUNT(*) FROM courses WHERE status="published"'),
            'instructors'  => (int) DB::scalar('SELECT COUNT(*) FROM users WHERE role_id=3 AND status="active"'),
            'certificates' => (int) DB::scalar('SELECT COUNT(*) FROM certificates WHERE status="active"'),
        ];
        $testimonials = [
            ['name' => 'Brian Okello', 'role' => 'Academy participant, Uganda', 'quote' => 'The career sessions helped me understand my strengths and choose a course that actually fits my goals.', 'initials' => 'BO'],
            ['name' => 'Ruth Achieng', 'role' => 'Academy participant, Kenya', 'quote' => 'I joined online from home and could still ask questions whenever I needed help. The sessions were practical and easy to follow.', 'initials' => 'RA'],
            ['name' => 'Emmanuel Tumusiime', 'role' => 'Academy participant, Rwanda', 'quote' => 'The AI and computer skills area gave me practical tools I use in my work every week.', 'initials' => 'ET'],
        ];
        $this->render('public/home', [
            'title' => 'Home', 'active' => 'home', 'courses' => $featured, 'categories' => $categories,
            'instructors' => $instructors, 'announcements' => $announcements, 'stats' => $stats,
            'testimonials' => $testimonials,
        ], 'public');
    }

    public function about(): void
    {
        $categories = DB::all('SELECT * FROM course_categories WHERE status="active" ORDER BY sort_order');
        $this->render('public/about', [
            'title' => 'About YCBN', 'active' => 'about', 'categories' => $categories,
        ], 'public');
    }

    public function programmes(): void
    {
        $categoryPager = TableQuery::paginate(
            'SELECT * FROM course_categories WHERE status="active" ORDER BY sort_order'
        );
        $categories = $categoryPager['rows'];
        $counts = DB::all('SELECT category_id, COUNT(*) AS total FROM courses WHERE status="published" GROUP BY category_id');
        $map = [];
        foreach ($counts as $row) { $map[$row['category_id']] = (int) $row['total']; }
        $this->render('public/programmes', [
            'title' => 'The Academy', 'active' => 'programmes', 'categories' => $categories,
            'counts' => $map, 'pagination' => $categoryPager,
        ], 'public');
    }

    public function courses(): void
    {
        [$sql, $params] = TableQuery::where(
            $this->publishedCoursesSql(), [],
            ['c.title', 'c.code', 'c.subtitle', 'c.description', 'cat.name'],
            ['category' => ['column' => 'c.category_id']]
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = $pagination['rows'];
        $categories = DB::all('SELECT * FROM course_categories WHERE status="active" ORDER BY sort_order');
        $counts = [];
        foreach (DB::all('SELECT category_id, COUNT(*) AS total FROM courses WHERE status="published" GROUP BY category_id') as $row) {
            $counts[$row['category_id']] = (int) $row['total'];
        }
        $categoryId = (int) query_value('category');
        $this->render('public/courses', [
            'title' => 'Learning Areas', 'active' => 'courses', 'courses' => $courses,
            'pagination' => $pagination, 'counts' => $counts,
            'categories' => $categories, 'categoryId' => $categoryId, 'search' => query_value('q'),
        ], 'public');
    }

    public function course(): void
    {
        $slug = (string) ($_GET['slug'] ?? '');
        if ($slug === '') {
            flash('warning', 'Please choose a course from the catalogue.');
            $this->go('courses');
        }
        $course = DB::one(
            'SELECT c.*, cat.name AS category_name, CONCAT(u.first_name," ",u.last_name) AS instructor_name,
                    u.id AS instructor_user_id, ip.specialization, ip.bio AS instructor_bio
             FROM courses c
             LEFT JOIN course_categories cat ON cat.id=c.category_id
             LEFT JOIN users u ON u.id=c.instructor_id
             LEFT JOIN instructor_profiles ip ON ip.user_id=u.id
             WHERE c.slug=? AND c.status="published" LIMIT 1',
            [$slug]
        );
        if (!$course) { abort(404, 'That course is not available.'); }
        $modules = DB::all(
            'SELECT m.*, (SELECT COUNT(*) FROM lessons l WHERE l.module_id=m.id AND l.status="published") AS lesson_count
             FROM course_modules m WHERE m.course_id=? ORDER BY m.sort_order',
            [$course['id']]
        );
        foreach ($modules as &$module) {
            $module['lessons'] = DB::all(
                'SELECT id,title,duration_minutes,is_preview FROM lessons WHERE module_id=? AND status="published" ORDER BY sort_order',
                [$module['id']]
            );
        }
        unset($module);
        $related = $this->publishedCourses(' AND c.category_id = ? AND c.id != ?', [$course['category_id'], $course['id']], 'LIMIT 3');
        $reviews = DB::all(
            'SELECT r.rating, r.title, r.body, r.created_at, CONCAT(u.first_name," ",u.last_name) AS student_name
             FROM reviews r JOIN users u ON u.id=r.student_id
             WHERE r.course_id=? AND r.status="approved" ORDER BY r.id DESC LIMIT 10',
            [$course['id']]
        );
        $this->render('public/course', [
            'title' => $course['title'], 'active' => 'courses', 'course' => $course,
            'modules' => $modules, 'related' => $related, 'reviews' => $reviews,
        ], 'public');
    }

    public function instructors(): void
    {
        $sql = 'SELECT u.id, u.first_name, u.last_name, u.avatar, ip.*,
                    (SELECT COUNT(*) FROM courses c WHERE c.instructor_id=u.id AND c.status="published") AS course_count,
                    (SELECT COUNT(DISTINCT e.student_id) FROM enrollments e JOIN courses c ON c.id=e.course_id WHERE c.instructor_id=u.id) AS student_count
             FROM users u JOIN instructor_profiles ip ON ip.user_id=u.id
             WHERE u.status="active" ORDER BY ip.years_experience DESC';
        $pagination = TableQuery::paginate($sql);
        $this->render('public/instructors', [
            'title' => 'Facilitators', 'active' => 'instructors',
            'instructors' => $pagination['rows'], 'pagination' => $pagination,
        ], 'public');
    }

    public function admissions(): void
    {
        $categories = DB::all('SELECT * FROM course_categories WHERE status="active" ORDER BY sort_order');
        $this->render('public/admissions', [
            'title' => 'How to Register', 'active' => 'admissions', 'categories' => $categories,
        ], 'public');
    }

    public function faq(): void
    {
        $faqs = [
            ['q' => 'Who can join the Academy?', 'a' => 'The Academy is open to youth and students, especially during the school holidays, as well as school leavers and young people ready to build practical skills. There is no enrolment, qualification or employer requirement — if the learning is useful to you, you are welcome.'],
            ['q' => 'When does the next programme start?', 'a' => 'The current holiday programme runs from 13 December 2026 to 31 January 2027, with live online sessions on Fridays to Sundays from 5:00 to 6:30 PM (EAT). Joining details are published on the programme page and in announcements.'],
            ['q' => 'Where do sessions take place?', 'a' => 'All sessions run live online. Registered participants receive the joining link and session timetable before their intake begins. A phone, tablet or computer with an internet connection is all you need to take part from anywhere.'],
            ['q' => 'How much does it cost, and how do I pay?', 'a' => 'The current fee is shown on the programme page. Pay by Airtel Money Pay: dial *185*9#, choose Pay / Merchant Payment, enter Merchant ID 7254276, confirm the account name Youth Capacity Building Network, enter the amount shown and confirm with your PIN. Send the confirmation to info@ycbn.org or 0756173796 / 0760315494.'],
            ['q' => 'What if I cannot afford the registration fee?', 'a' => 'Contact us before the intake starts. YCBN works with donors and partners to provide supported places so that the fee is not a barrier.'],
            ['q' => 'Will I receive a certificate?', 'a' => 'Yes. Certificates are awarded to participants who successfully complete a programme. The certificate records the learning areas covered and can be used in a CV or application.'],
            ['q' => 'Can an organisation sponsor a group of participants?', 'a' => 'Yes. YCBN welcomes sponsorships and partnerships that widen access to the Academy. Contact us and tell us how many places you would like to fund.'],
            ['q' => 'Who runs the Academy?', 'a' => 'Youth Capacity Building Network (YCBN), a youth-led development organisation in Uganda delivering WASH, digital skills, innovation, environment and youth empowerment programmes.'],
        ];
        $this->render('public/faq', ['title' => 'Frequently Asked Questions', 'active' => 'faq', 'faqs' => $faqs], 'public');
    }

    public function news(): void
    {
        $sql = 'SELECT a.*, CONCAT(u.first_name," ",u.last_name) AS author_name, c.title AS course_title
             FROM announcements a JOIN users u ON u.id=a.author_id
             LEFT JOIN courses c ON c.id=a.course_id
             WHERE a.status="published" ORDER BY COALESCE(a.published_at,a.created_at) DESC';
        $pagination = TableQuery::paginate($sql);
        $this->render('public/news', [
            'title' => 'News & Announcements', 'active' => 'news',
            'announcements' => $pagination['rows'], 'pagination' => $pagination,
        ], 'public');
    }

    public function contact(): void
    {
        if (is_post()) {
            $this->csrfOrFail();
            $data = $this->validate([
                'name' => 'required|min:2|max:120',
                'email' => 'required|email|max:150',
                'subject' => 'required|min:3|max:200',
                'message' => 'required|min:10',
            ]);
            if ($data) {
                DB::query(
                    'INSERT INTO contact_inquiries (name,email,phone,subject,message,created_at,updated_at) VALUES (?,?,?,?,?,NOW(),NOW())',
                    [$data['name'], $data['email'], $_POST['phone'] ?? '', $data['subject'], $data['message']]
                );
                flash('success', 'Thank you for contacting us. Our admissions team will reply shortly.');
                $this->go('contact');
            }
        }
        $this->render('public/contact', ['title' => 'Contact Us', 'active' => 'contact'], 'public');
    }

    public function verifyCertificate(): void
    {
        $code = trim((string) ($_GET['code'] ?? ''));
        $result = null;
        if ($code !== '') {
            $cert = DB::one(
                'SELECT cert.*, CONCAT(u.first_name," ",u.last_name) AS student_name, c.title AS course_title,
                        CONCAT(iss.first_name," ",iss.last_name) AS issued_by_name
                 FROM certificates cert
                 JOIN users u ON u.id=cert.student_id
                 JOIN courses c ON c.id=cert.course_id
                 LEFT JOIN users iss ON iss.id=cert.issued_by
                 WHERE cert.verification_code=? OR cert.certificate_number=? LIMIT 1',
                [$code, $code]
            );
            if ($cert) {
                $result = $cert;
                $valid = $cert['status'] === 'active';
                DB::query(
                    'INSERT INTO certificate_verifications (certificate_id,code_checked,verifier_ip,result,created_at) VALUES (?,?,?,?,NOW())',
                    [$cert['id'], $code, $_SERVER['REMOTE_ADDR'] ?? null, $valid ? 'valid' : 'revoked']
                );
            } else {
                DB::query(
                    'INSERT INTO certificate_verifications (code_checked,verifier_ip,result,created_at) VALUES (?,?, "invalid", NOW())',
                    [$code, $_SERVER['REMOTE_ADDR'] ?? null]
                );
            }
        }
        $this->render('public/verify', [
            'title' => 'Verify a Certificate', 'active' => '', 'code' => $code, 'result' => $result,
        ], 'public');
    }
}
