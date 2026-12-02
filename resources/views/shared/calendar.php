<?php /** @var array $rows @var array $courses @var int $month @var int $year */ ?>
<div class="mb-7 flex flex-wrap items-center justify-between gap-3">
  <div><h2 class="text-2xl font-bold">Academy calendar</h2><p class="mt-1 text-sm text-slate-500"><?= date('F Y', mktime(0, 0, 0, $month, 1, $year)) ?></p></div>
  <form method="get" action="<?= url('index.php') ?>" class="flex gap-2"><input type="hidden" name="r" value="calendar"><select class="form-select" name="month"><?php for ($m = 1; $m <= 12; $m++): ?><option value="<?= $m ?>" <?= $m === $month ? 'selected' : '' ?>><?= date('F', mktime(0, 0, 0, $m, 1)) ?></option><?php endfor; ?></select><input class="form-input w-24" type="number" name="year" value="<?= $year ?>"><button class="btn-outline btn-sm">Go</button></form>
</div>
<?php if (role_is('instructor', 'admin', 'super_admin')): ?>
<section class="card mb-7 p-6">
  <h3 class="font-bold">Add event</h3>
  <form method="post" action="<?= route('calendar/save') ?>" class="mt-4 grid gap-4 sm:grid-cols-2"><?= csrf_field() ?>
    <input class="form-input" name="title" placeholder="Event title" required>
    <select class="form-select" name="event_type"><option value="class">Class</option><option value="exam">Examination</option><option value="assignment">Assignment</option><option value="holiday">Holiday</option><option value="general">General</option></select>
    <input class="form-input" type="datetime-local" name="starts_at" required>
    <input class="form-input" type="datetime-local" name="ends_at">
    <select class="form-select" name="course_id"><option value="">No course</option><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>"><?= e($course['title']) ?></option><?php endforeach; ?></select>
    <input class="form-input" name="location" placeholder="Location or link">
    <textarea class="form-textarea sm:col-span-2" name="description" rows="2" placeholder="Description"></textarea>
    <button class="btn-primary sm:col-span-2"><?= icon('plus', 'h-4 w-4') ?> Add to calendar</button>
  </form>
</section>
<?php endif; ?>
<section class="card divide-y divide-slate-100">
  <?php if (!$rows): ?><p class="p-10 text-center text-sm text-slate-500">No events this month.</p><?php endif; ?>
  <?php foreach ($rows as $row): ?>
    <div class="flex items-start gap-4 p-5"><div class="grid h-12 w-12 shrink-0 place-items-center rounded-xl bg-brand-50 text-brand-700"><span class="text-xs font-bold"><?= date('d M', strtotime($row['starts_at'])) ?></span></div><div class="min-w-0 flex-1"><h3 class="font-semibold"><?= e($row['title']) ?></h3><p class="text-xs text-slate-500"><?= date_fmt($row['starts_at'], true) ?> <?= $row['ends_at'] ? '– ' . date_fmt($row['ends_at'], true) : '' ?></p><p class="mt-1 text-sm text-slate-600"><?= e($row['description']) ?></p><p class="mt-1 text-xs text-slate-400"><?= e($row['course_title'] ?? '') ?> <?= $row['instructor_name'] ? '· ' . e($row['instructor_name']) : '' ?> <?= $row['location'] ? '· ' . e($row['location']) : '' ?></p></div><span class="chip"><?= e($row['event_type']) ?></span></div>
  <?php endforeach; ?>
</section>
