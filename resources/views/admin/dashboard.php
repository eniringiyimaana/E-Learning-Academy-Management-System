<?php /** @var array $stats $enrollmentChart $revenueChart $courseChart $recentUsers $recentPayments $activities $pending */ ?>
<div class="mb-8 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
  <div><h2 class="text-2xl font-bold text-slate-900">Administration Dashboard</h2><p class="mt-1 text-sm text-slate-500">Institutional overview and performance at a glance.</p></div>
  <a href="<?= route('admin/reports') ?>" class="btn-outline"><?= icon('chart', 'h-4 w-4') ?> Open reports</a>
</div>

<div class="grid gap-4 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-5">
  <?php foreach ([
    ['Total students', $stats['students'], 'users', 'bg-brand-50 text-brand-600'],
    ['Active students', $stats['active_students'], 'check-circle', 'bg-emerald-50 text-emerald-600'],
    ['Instructors', $stats['instructors'], 'graduation', 'bg-sky-50 text-sky-600'],
    ['Courses', $stats['courses'], 'book', 'bg-violet-50 text-violet-600'],
    ['Active enrollments', $stats['enrollments'], 'layer', 'bg-amber-50 text-amber-600'],
    ['Completed courses', $stats['completed'], 'award', 'bg-teal-50 text-teal-600'],
    ['Pending payments', $stats['pending_payments'], 'clock', 'bg-orange-50 text-orange-600'],
    ['Confirmed payments', $stats['confirmed'], 'shield', 'bg-emerald-50 text-emerald-600'],
    ['Certificates issued', $stats['certificates'], 'award', 'bg-gold-50 text-gold-600'],
    ['Total revenue', money($stats['revenue']), 'card', 'bg-slate-100 text-slate-600'],
  ] as [$label, $value, $ico, $color]): ?>
    <div class="stat-card"><span class="grid h-11 w-11 place-items-center rounded-xl <?= $color ?>"><?= icon($ico, 'h-5 w-5') ?></span><p class="mt-4 text-xl font-bold text-slate-900"><?= e((string) $value) ?></p><p class="text-xs text-slate-500"><?= e($label) ?></p></div>
  <?php endforeach; ?>
</div>

<div class="mt-8 grid gap-6 xl:grid-cols-3">
  <section class="card p-6 xl:col-span-2">
    <div class="flex items-center justify-between"><h3 class="font-bold">Enrollment Trend</h3><span class="text-xs text-slate-400">Last 8 periods</span></div>
    <?php $maxE = max(1, ...array_column($enrollmentChart, 'total')); ?>
    <div class="mt-6 flex h-52 items-end gap-3">
      <?php if (!$enrollmentChart): ?><p class="text-sm text-slate-500">No enrollment data yet.</p><?php endif; ?>
      <?php foreach ($enrollmentChart as $row): ?>
        <div class="flex flex-1 flex-col items-center gap-2">
          <div class="relative flex h-full w-full items-end"><div class="w-full rounded-t-lg bg-gradient-to-t from-brand-700 to-brand-400" style="height:<?= max(4, (int) ($row['total'] / $maxE * 100)) ?>%"></div><span class="absolute -top-5 w-full text-center text-[10px] font-semibold text-slate-600"><?= (int) $row['total'] ?></span></div>
          <span class="whitespace-nowrap text-[10px] text-slate-400"><?= e($row['label']) ?></span>
        </div>
      <?php endforeach; ?>
    </div>
  </section>

  <section class="card p-6">
    <h3 class="font-bold">Enrollments by Course</h3>
    <div class="mt-5 space-y-4">
      <?php if (!$courseChart): ?><p class="text-sm text-slate-500">No data.</p><?php endif; ?>
      <?php $maxC = max(1, ...array_column($courseChart, 'total')); foreach ($courseChart as $row): ?>
        <div>
          <div class="flex justify-between text-xs"><span class="truncate pr-2 text-slate-600"><?= e(truncate($row['title'], 30)) ?></span><span class="font-semibold"><?= (int) $row['total'] ?></span></div>
          <div class="progress-track mt-1.5"><div class="progress-fill" style="width:<?= (int) ($row['total'] / $maxC * 100) ?>%"></div></div>
        </div>
      <?php endforeach; ?>
    </div>
  </section>
</div>

<div class="mt-6 grid gap-6 xl:grid-cols-3">
  <section class="card xl:col-span-2">
    <div class="flex items-center justify-between border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Recent Registrations</h3><a class="text-xs font-semibold text-brand-700" href="<?= route('admin/entity&entity=students') ?>">Manage students</a></div>
    <div class="table-wrap rounded-none border-0"><table class="table-academy"><thead><tr><th>Name</th><th>Email</th><th>Joined</th></tr></thead><tbody>
      <?php foreach ($recentUsers as $user): ?><tr><td class="font-semibold"><?= e($user['first_name'] . ' ' . $user['last_name']) ?></td><td class="text-slate-500"><?= e($user['email']) ?></td><td class="text-slate-500"><?= e(time_ago($user['created_at'])) ?></td></tr><?php endforeach; ?>
    </tbody></table></div>
  </section>

  <section class="card">
    <div class="border-b border-slate-100 px-5 py-4"><h3 class="font-bold">Pending Approvals</h3></div>
    <div class="divide-y divide-slate-100">
      <?php if (!$pending): ?><p class="p-8 text-center text-sm text-slate-500">Nothing pending.</p><?php endif; ?>
      <?php foreach ($pending as $item): ?>
        <div class="flex items-center justify-between gap-2 p-4"><div class="min-w-0"><p class="truncate font-mono text-xs font-semibold"><?= e($item['reference_number']) ?></p><p class="text-xs text-slate-500"><?= e(money($item['amount'])) ?></p></div><a href="<?= route('admin/entity&entity=payments') ?>" class="btn-primary btn-sm">Review</a></div>
      <?php endforeach; ?>
    </div>
  </section>
</div>

<div class="mt-6 grid gap-6 xl:grid-cols-2">
  <section class="card">
    <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Recent Payments</h3><a class="text-xs font-semibold text-brand-700" href="<?= route('admin/entity&entity=payments') ?>">View all</a></div>
    <div class="table-wrap rounded-none border-0"><table class="table-academy"><thead><tr><th>Reference</th><th>Student</th><th>Amount</th><th>Status</th></tr></thead><tbody>
      <?php foreach ($recentPayments as $row): ?><tr><td class="font-mono text-xs"><?= e($row['reference_number']) ?></td><td><?= e($row['student_name']) ?></td><td class="font-semibold"><?= e(money($row['amount'])) ?></td><td><?= status_badge($row['status']) ?></td></tr><?php endforeach; ?>
    </tbody></table></div>
  </section>
  <section class="card">
    <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Recent Activities</h3></div>
    <div class="divide-y divide-slate-100">
      <?php foreach ($activities as $row): ?>
        <div class="flex items-start gap-3 p-4"><span class="grid h-8 w-8 shrink-0 place-items-center rounded-lg bg-slate-100 text-slate-500"><?= icon($row['severity'] === 'error' ? 'warning' : 'info', 'h-4 w-4') ?></span><div class="min-w-0 flex-1"><p class="text-sm"><strong><?= e($row['user_name'] ?: 'System') ?></strong> <?= e($row['action']) ?> · <?= e($row['module']) ?></p><p class="truncate text-xs text-slate-500"><?= e($row['description']) ?></p></div><span class="text-[10px] text-slate-400"><?= e(time_ago($row['created_at'])) ?></span></div>
      <?php endforeach; ?>
    </div>
  </section>
</div>
