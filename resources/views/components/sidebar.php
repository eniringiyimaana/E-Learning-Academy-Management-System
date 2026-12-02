<?php
$role = $role ?? auth()->role();
$active = $active ?? '';
$menus = [
  'student' => [
    ['group' => 'LEARNING', 'items' => [
      ['student/dashboard', 'Dashboard', 'grid'],
      ['student/courses', 'My Courses', 'book'],
      ['student/classroom', 'Live Classroom', 'video'],
      ['student/assignments', 'Assignments', 'clipboard'],
      ['student/exams', 'Examinations', 'file'],
      ['student/quizzes', 'Quizzes', 'question'],
      ['student/results', 'Results', 'chart'],
      ['student/gradebook', 'Gradebook', 'list'],
      ['calendar', 'Calendar', 'calendar'],
      ['forum', 'Community forum', 'users'],
    ]],
    ['group' => 'ACCOUNT', 'items' => [
      ['student/payments', 'Payments', 'card'],
      ['student/certificates', 'Certificates', 'award'],
      ['student/renewals', 'Renewal requests', 'refresh'],
      ['student/admission-letters', 'Admission Letters', 'file'],
      ['student/messages', 'Messages', 'message'],
      ['student/announcements', 'Announcements', 'bell'],
      ['student/alumni', 'Alumni profile', 'graduation'],
      ['student/consents', 'Privacy & consent', 'shield'],
      ['student/profile', 'My Profile', 'user'],
    ]],
  ],
  'instructor' => [
    ['group' => 'TEACHING', 'items' => [
      ['instructor/dashboard', 'Dashboard', 'grid'],
      ['instructor/courses', 'My Courses', 'book'],
      ['instructor/modules', 'Modules', 'layer'],
      ['instructor/lessons', 'Lessons', 'video'],
      ['instructor/classroom', 'Live Classroom', 'video'],
      ['instructor/materials', 'Materials', 'clip'],
      ['instructor/assignments', 'Assignments', 'clipboard'],
      ['instructor/submissions', 'Submissions', 'check-circle'],
      ['instructor/exams', 'Examinations', 'file'],
      ['instructor/exam-grading', 'Manual Grading', 'check-circle'],
      ['instructor/quizzes', 'Quizzes', 'question'],
      ['instructor/quiz-grading', 'Quiz grading', 'check-circle'],
      ['instructor/question-bank', 'Question bank', 'books'],
      ['instructor/rubrics', 'Rubrics', 'list'],
      ['instructor/gradebook', 'Gradebook', 'chart'],
      ['instructor/attendance', 'Attendance', 'calendar'],
      ['instructor/proctoring', 'Exam integrity', 'shield'],
      ['calendar', 'Calendar', 'calendar'],
      ['forum', 'Community forum', 'users'],
    ]],
    ['group' => 'PEOPLE', 'items' => [
      ['instructor/students', 'Students', 'users'],
      ['instructor/messages', 'Messages', 'message'],
      ['instructor/profile', 'My Profile', 'user'],
    ]],
  ],
  'admin' => [
    ['group' => 'OVERVIEW', 'items' => [
      ['admin/dashboard', 'Dashboard', 'grid'],
      ['admin/reports', 'Reports & Analytics', 'chart'],
    ]],
    ['group' => 'MANAGEMENT', 'items' => [
      ['admin/entity&entity=users', 'All Users', 'users'],
      ['admin/entity&entity=students', 'Students', 'user'],
      ['admin/entity&entity=instructors', 'Instructors', 'graduation'],
      ['admin/entity&entity=categories', 'Categories', 'layer'],
      ['admin/entity&entity=courses', 'Courses', 'book'],
      ['admin/entity&entity=modules', 'Modules', 'list'],
      ['admin/entity&entity=lessons', 'Lessons', 'video'],
      ['admin/entity&entity=materials', 'Materials', 'clip'],
      ['admin/entity&entity=assignments', 'Assignments', 'clipboard'],
      ['admin/entity&entity=exams', 'Examinations', 'file'],
      ['admin/entity&entity=enrollments', 'Enrollments', 'check-circle'],
      ['admin/entity&entity=payments', 'Payments', 'card'],
      ['admin/entity&entity=certificates', 'Certificates', 'award'],
      ['admin/quizzes', 'Quizzes', 'question'],
      ['admin/quiz-grading', 'Quiz grading', 'check-circle'],
      ['admin/question-bank', 'Question bank', 'books'],
      ['admin/rubrics', 'Rubrics', 'list'],
      ['admin/gradebook', 'Gradebook', 'chart'],
      ['admin/reviews', 'Reviews', 'star'],
      ['admin/forum', 'Forum', 'users'],
    ]],
    ['group' => 'ACADEMIC & COMMERCE', 'items' => [
      ['admin/intakes', 'Intakes', 'calendar'],
      ['admin/cohorts', 'Cohorts', 'users'],
      ['admin/prerequisites', 'Prerequisites', 'layer'],
      ['calendar', 'Calendar', 'calendar'],
      ['admin/gateway', 'Payment gateways', 'card'],
      ['admin/coupons', 'Coupons', 'target'],
      ['admin/installments', 'Installments', 'list'],
      ['admin/renewals', 'Cert. renewals', 'refresh'],
      ['admin/alumni', 'Alumni', 'graduation'],
      ['admin/parents', 'Parent links', 'users'],
    ]],
    ['group' => 'SYSTEM', 'items' => [
      ['admin/announcements', 'Announcements', 'bell'],
      ['admin/messages', 'Messages', 'message'],
      ['admin/entity&entity=inquiries', 'Inquiries', 'mail'],
      ['admin/email-queue', 'Email queue', 'mail'],
      ['admin/scheduled-reports', 'Scheduled reports', 'clock'],
      ['admin/attendance', 'Attendance', 'calendar'],
      ['admin/proctoring', 'Exam integrity', 'shield'],
      ['admin/gdpr', 'Data requests', 'shield'],
      ['admin/bulk', 'Bulk data', 'upload'],
      ['admin/api-tokens', 'API tokens', 'key'],
      ['admin/backups', 'Backups', 'download'],
      ['admin/translations', 'Translations', 'globe'],
      ['admin/content', 'Website Content', 'globe'],
      ['admin/settings', 'Settings', 'setting'],
      ['admin/permissions', 'Permissions', 'shield'],
      ['admin/logs', 'Activity Logs', 'list'],
    ]],
  ],
  'parent' => [
    ['group' => 'OVERVIEW', 'items' => [
      ['parent/dashboard', 'Child progress', 'grid'],
      ['calendar', 'Calendar', 'calendar'],
      ['forum', 'Community forum', 'users'],
    ]],
  ],
];
$menus['super_admin'] = $menus['admin'];
$app = config('app');
?>
<aside id="app-sidebar" class="fixed inset-y-0 left-0 z-[60] flex w-72 -translate-x-full flex-col border-r border-slate-200 bg-white transition-transform duration-300 lg:translate-x-0">
  <div class="flex h-[72px] shrink-0 items-center justify-between border-b border-slate-100 px-5">
    <a href="<?= route(dashboard_route()) ?>" class="flex items-center gap-2.5">
      <img class="h-9 w-9 shrink-0 object-contain" src="<?= asset('images/logo.png') ?>" alt="<?= e($app['name']) ?> logo">
      <span class="text-sm font-bold leading-tight text-slate-900"><?= e($app['name']) ?></span>
    </a>
    <button type="button" class="btn-ghost btn-sm lg:hidden" data-sidebar-close aria-label="Close menu"><?= icon('x', 'h-5 w-5') ?></button>
  </div>

  <div class="flex-1 space-y-6 overflow-y-auto px-3 py-5">
    <?php foreach ($menus[$role] ?? [] as $group): ?>
      <div>
        <p class="mb-2 px-3 text-[10px] font-bold tracking-[0.18em] text-slate-400"><?= e($group['group']) ?></p>
        <div class="space-y-1">
          <?php foreach ($group['items'] as [$path, $label, $ico]): ?>
            <?php $isActive = ($active === $path); ?>
            <a href="<?= route($path) ?>" class="side-link <?= $isActive ? 'side-link-active' : '' ?>">
              <?= icon($ico, 'h-[18px] w-[18px] shrink-0') ?><span><?= e($label) ?></span>
            </a>
          <?php endforeach; ?>
        </div>
      </div>
    <?php endforeach; ?>
  </div>

  <div class="border-t border-slate-100 p-4">
    <a href="<?= route('home') ?>" class="side-link"><?= icon('globe', 'h-[18px] w-[18px]') ?> View website</a>
    <a href="<?= route('logout') ?>" class="side-link text-rose-600 hover:bg-rose-50 hover:text-rose-700"><?= icon('logout', 'h-[18px] w-[18px]') ?> Sign out</a>
  </div>
</aside>
<div id="sidebar-backdrop" class="fixed inset-0 z-50 hidden bg-slate-900/40 lg:hidden"></div>
