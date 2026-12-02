<?php /** @var array $rows @var array $intakes @var array $courses */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Cohorts</h2><p class="mt-1 text-sm text-slate-500">Groups of students within an intake and course.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">Add cohort</h3><form method="post" action="<?= route('admin/cohort-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-5"><?= csrf_field() ?>
<select class="form-select" name="intake_id" required><option value="">Intake…</option><?php foreach ($intakes as $i): ?><option value="<?= (int) $i['id'] ?>"><?= e($i['name']) ?></option><?php endforeach; ?></select>
<select class="form-select" name="course_id" required><option value="">Course…</option><?php foreach ($courses as $c): ?><option value="<?= (int) $c['id'] ?>"><?= e($c['title']) ?></option><?php endforeach; ?></select>
<input class="form-input" name="name" placeholder="Cohort name" required><input class="form-input" type="number" name="capacity" placeholder="Capacity"><select class="form-select" name="status"><option value="open">Open</option><option value="planned">Planned</option><option value="closed">Closed</option></select><button class="btn-primary sm:col-span-5"><?= icon('plus', 'h-4 w-4') ?> Save cohort</button></form></section>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Cohort</th><th>Intake</th><th>Course</th><th>Students</th><th>Capacity</th><th>Status</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No cohorts yet.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td class="font-semibold"><?= e($row['name']) ?></td><td><?= e($row['intake_name']) ?></td><td><?= e($row['course_title']) ?></td><td><?= (int) $row['students'] ?></td><td><?= e($row['capacity'] ?? 'Unlimited') ?></td><td><?= status_badge($row['status']) ?></td></tr><?php endforeach; ?>
</tbody></table></div><div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'cohorts']); ?></div></section>
