<?php /** @var array $stats $submissions $courses $messages */ ?>
<div class="mb-8"><h2 class="text-2xl font-bold text-slate-900">Welcome, <?= e(user()['first_name']) ?> 👋</h2><p class="mt-1 text-sm text-slate-500">Manage your courses, content and learner assessments.</p></div>

<div class="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
  <?php foreach ([
    ['My courses', $stats['courses'], 'book', 'bg-brand-50 text-brand-600'],
    ['Students taught', $stats['students'], 'users', 'bg-emerald-50 text-emerald-600'],
    ['Lessons', $stats['lessons'], 'video', 'bg-sky-50 text-sky-600'],
    ['Submissions to grade', $stats['pending_grades'], 'clipboard', 'bg-amber-50 text-amber-600'],
  ] as [$label, $value, $ico, $color]): ?>
    <div class="stat-card"><span class="grid h-11 w-11 place-items-center rounded-xl <?= $color ?>"><?= icon($ico, 'h-5 w-5') ?></span><p class="mt-4 text-2xl font-bold"><?= (int) $value ?></p><p class="text-xs text-slate-500"><?= e($label) ?></p></div>
  <?php endforeach; ?>
</div>

<div class="mt-8 grid gap-6 xl:grid-cols-3">
  <section class="card xl:col-span-2">
    <div class="flex items-center justify-between border-b border-slate-100 px-6 py-4"><h3 class="font-bold">My Courses</h3><a class="text-xs font-semibold text-brand-700" href="<?= route('instructor/courses') ?>">Manage all</a></div>
    <div class="divide-y divide-slate-100">
      <?php if (!$courses): ?><p class="p-10 text-center text-sm text-slate-500">No courses assigned yet.</p><?php endif; ?>
      <?php foreach ($courses as $course): ?>
        <div class="flex items-center gap-4 p-5">
          <span class="grid h-11 w-11 shrink-0 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon('book', 'h-5 w-5') ?></span>
          <div class="min-w-0 flex-1"><p class="truncate font-semibold"><?= e($course['title']) ?></p><p class="text-xs text-slate-500"><?= (int) $course['students'] ?> students · <?= e($course['code']) ?></p></div>
          <?= status_badge($course['status']) ?>
          <a href="<?= route('instructor/course-form&id=' . $course['id']) ?>" class="btn-outline btn-sm">Edit</a>
        </div>
      <?php endforeach; ?>
    </div>
  </section>

  <section class="card">
    <div class="border-b border-slate-100 px-5 py-4"><h3 class="font-bold">Recent Submissions</h3></div>
    <div class="divide-y divide-slate-100">
      <?php if (!$submissions): ?><p class="p-8 text-center text-sm text-slate-500">No submissions yet.</p><?php endif; ?>
      <?php foreach ($submissions as $item): ?>
        <a href="<?= route('instructor/submissions') ?>" class="flex items-center gap-3 p-4 hover:bg-slate-50">
          <span class="grid h-9 w-9 shrink-0 place-items-center rounded-lg bg-amber-50 text-amber-600"><?= icon('clipboard', 'h-4 w-4') ?></span>
          <span class="min-w-0 flex-1"><span class="block truncate text-sm font-semibold"><?= e($item['student_name']) ?></span><span class="block truncate text-xs text-slate-500"><?= e($item['assignment_title']) ?></span></span>
          <?= status_badge($item['status']) ?>
        </a>
      <?php endforeach; ?>
    </div>
  </section>
</div>

<div class="mt-6 grid gap-6 lg:grid-cols-2">
  <section class="card p-6">
    <h3 class="font-bold">Quick actions</h3>
    <div class="mt-4 grid gap-3 sm:grid-cols-2">
      <a href="<?= route('instructor/course-form') ?>" class="btn-outline justify-start"><?= icon('plus', 'h-4 w-4') ?> New course</a>
      <a href="<?= route('instructor/lesson-form') ?>" class="btn-outline justify-start"><?= icon('video', 'h-4 w-4') ?> New lesson</a>
      <a href="<?= route('instructor/assignment-form') ?>" class="btn-outline justify-start"><?= icon('clipboard', 'h-4 w-4') ?> New assignment</a>
      <a href="<?= route('instructor/exam-form') ?>" class="btn-outline justify-start"><?= icon('file', 'h-4 w-4') ?> New examination</a>
    </div>
  </section>
  <section class="card p-6">
    <h3 class="font-bold">Recent messages</h3>
    <div class="mt-4 space-y-3">
      <?php if (!$messages): ?><p class="text-sm text-slate-500">No messages.</p><?php endif; ?>
      <?php foreach ($messages as $message): ?>
        <a href="<?= route('instructor/messages') ?>" class="flex items-center justify-between gap-3 text-sm"><span class="truncate"><?= e($message['sender_name']) ?>: <?= e($message['subject']) ?></span><span class="text-xs text-slate-400"><?= e(time_ago($message['created_at'])) ?></span></a>
      <?php endforeach; ?>
    </div>
  </section>
</div>
