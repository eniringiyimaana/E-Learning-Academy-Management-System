<?php /** @var array $enrollments $assignments $exams $results $announcements $stats */ ?>
<div class="mb-8 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
  <div>
    <h2 class="text-2xl font-bold text-slate-900">Welcome back, <?= e(user()['first_name']) ?> 👋</h2>
    <p class="mt-1 text-sm text-slate-500">Here is what is happening with your learning journey.</p>
  </div>
  <a href="<?= route('student/courses') ?>" class="btn-primary"><?= icon('book', 'h-4 w-4') ?> Browse courses</a>
</div>

<div class="grid gap-4 sm:grid-cols-2 xl:grid-cols-5">
  <?php foreach ([
    ['Enrolled courses', $stats['enrolled'], 'book', 'bg-brand-50 text-brand-600'],
    ['Active', $stats['active'], 'play', 'bg-emerald-50 text-emerald-600'],
    ['Completed', $stats['completed'], 'check-circle', 'bg-sky-50 text-sky-600'],
    ['Certificates', $stats['certificates'], 'award', 'bg-gold-50 text-gold-600'],
    ['Pending payments', $stats['pending_payments'], 'card', 'bg-amber-50 text-amber-600'],
  ] as [$label, $value, $ico, $color]): ?>
    <div class="stat-card">
      <span class="grid h-11 w-11 place-items-center rounded-xl <?= $color ?>"><?= icon($ico, 'h-5 w-5') ?></span>
      <p class="mt-4 text-2xl font-bold text-slate-900"><?= (int) $value ?></p>
      <p class="text-xs text-slate-500"><?= e($label) ?></p>
    </div>
  <?php endforeach; ?>
</div>

<div class="mt-8 grid gap-6 xl:grid-cols-3">
  <section class="card xl:col-span-2">
    <div class="flex items-center justify-between border-b border-slate-100 px-6 py-4">
      <h3 class="font-bold text-slate-900">My Courses</h3>
      <a href="<?= route('student/courses') ?>" class="text-xs font-semibold text-brand-700">View all</a>
    </div>
    <div class="divide-y divide-slate-100">
      <?php if (!$enrollments): ?>
        <div class="p-10 text-center text-sm text-slate-500">You have not enrolled in any course yet. <a class="text-brand-700 font-semibold" href="<?= route('student/courses') ?>">Browse the catalogue</a>.</div>
      <?php endif; ?>
      <?php foreach ($enrollments as $enrollment): ?>
        <?php
          $pct = percent((int) $enrollment['done_lessons'], (int) $enrollment['total_lessons']);
          $locked = !in_array($enrollment['payment_status'], ['verified', 'not_required'], true)
              || !in_array($enrollment['status'], ['active', 'completed'], true);
        ?>
        <a href="<?= $locked ? route('student/payments') : route('student/course&id=' . $enrollment['course_id']) ?>" class="flex flex-col gap-4 p-5 transition hover:bg-slate-50 sm:flex-row sm:items-center">
          <div class="grid h-12 w-12 shrink-0 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon('book', 'h-5 w-5') ?></div>
          <div class="min-w-0 flex-1">
            <div class="flex flex-wrap items-center gap-2">
              <p class="truncate font-semibold text-slate-900"><?= e($enrollment['title']) ?></p>
              <?= status_badge($enrollment['status']) ?>
              <?php if ($locked): ?><span class="text-[11px] font-semibold text-amber-600">Payment pending</span><?php endif; ?>
            </div>
            <p class="mt-1 text-xs text-slate-500"><?= e($enrollment['code']) ?> · <?= (int) $enrollment['done_lessons'] ?> of <?= (int) $enrollment['total_lessons'] ?> lessons · <?= e(money($enrollment['price'] ?? 0)) ?></p>
            <div class="progress-track mt-2 max-w-md"><div class="progress-fill" style="width:<?= $pct ?>%"></div></div>
          </div>
          <div class="text-right"><p class="text-lg font-bold text-brand-700"><?= $pct ?>%</p><p class="text-[11px] text-slate-400">complete</p></div>
        </a>
      <?php endforeach; ?>
    </div>
  </section>

  <div class="space-y-6">
    <section class="card">
      <div class="border-b border-slate-100 px-5 py-4"><h3 class="font-bold">Upcoming Assignments</h3></div>
      <div class="divide-y divide-slate-100">
        <?php if (!$assignments): ?><p class="p-6 text-sm text-slate-500">Nothing due right now.</p><?php endif; ?>
        <?php foreach (array_slice($assignments, 0, 4) as $item): ?>
          <a href="<?= route('student/assignment&id=' . $item['id']) ?>" class="flex items-start gap-3 p-4 hover:bg-slate-50">
            <span class="grid h-9 w-9 shrink-0 place-items-center rounded-lg bg-amber-50 text-amber-600"><?= icon('clipboard', 'h-4 w-4') ?></span>
            <span class="min-w-0 flex-1">
              <span class="block truncate text-sm font-semibold"><?= e($item['title']) ?></span>
              <span class="block text-xs text-slate-500"><?= e($item['course_title']) ?> · Due <?= e(date_fmt($item['due_date'])) ?></span>
            </span>
            <?php if ($item['submission_status']): ?><?= status_badge($item['submission_status']) ?><?php endif; ?>
          </a>
        <?php endforeach; ?>
      </div>
    </section>

    <section class="card">
      <div class="border-b border-slate-100 px-5 py-4"><h3 class="font-bold">Upcoming Examinations</h3></div>
      <div class="divide-y divide-slate-100">
        <?php if (!$exams): ?><p class="p-6 text-sm text-slate-500">No scheduled examinations.</p><?php endif; ?>
        <?php foreach (array_slice($exams, 0, 4) as $item): ?>
          <a href="<?= route('student/exams') ?>" class="flex items-start gap-3 p-4 hover:bg-slate-50">
            <span class="grid h-9 w-9 shrink-0 place-items-center rounded-lg bg-rose-50 text-rose-600"><?= icon('clock', 'h-4 w-4') ?></span>
            <span class="min-w-0 flex-1">
              <span class="block truncate text-sm font-semibold"><?= e($item['title']) ?></span>
              <span class="block text-xs text-slate-500"><?= (int) $item['duration_minutes'] ?> min · <?= (int) $item['attempts'] ?> attempt(s) used</span>
            </span>
          </a>
        <?php endforeach; ?>
      </div>
    </section>
  </div>
</div>

<div class="mt-6 grid gap-6 xl:grid-cols-2">
  <section class="card">
    <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Recent Results</h3></div>
    <div class="divide-y divide-slate-100">
      <?php if (!$results): ?><p class="p-6 text-sm text-slate-500">No results yet. Take an examination to see your performance here.</p><?php endif; ?>
      <?php foreach ($results as $result): ?>
        <?php $pass = (float) $result['score'] >= (float) $result['pass_score']; ?>
        <div class="flex items-center justify-between gap-3 p-4">
          <div class="min-w-0"><p class="truncate text-sm font-semibold"><?= e($result['exam_title']) ?></p><p class="text-xs text-slate-500"><?= e($result['course_title']) ?> · <?= e(date_fmt($result['submitted_at'], true)) ?></p></div>
          <div class="text-right"><p class="text-lg font-bold <?= $pass ? 'text-emerald-600' : 'text-rose-600' ?>"><?= number_format((float) $result['score'], 0) ?></p><p class="text-[10px] uppercase text-slate-400"><?= $pass ? 'Passed' : 'Below pass mark' ?></p></div>
        </div>
      <?php endforeach; ?>
    </div>
  </section>

  <section class="card">
    <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Announcements</h3></div>
    <div class="divide-y divide-slate-100">
      <?php if (!$announcements): ?><p class="p-6 text-sm text-slate-500">No announcements at the moment.</p><?php endif; ?>
      <?php foreach ($announcements as $item): ?>
        <div class="p-4">
          <p class="text-xs text-brand-600"><?= e(date_fmt($item['published_at'] ?: $item['created_at'])) ?> · <?= e($item['author_name']) ?></p>
          <p class="mt-1 text-sm font-semibold"><?= e($item['title']) ?></p>
          <p class="mt-1 line-clamp-2 text-xs text-slate-500"><?= e($item['content']) ?></p>
        </div>
      <?php endforeach; ?>
    </div>
  </section>
</div>
