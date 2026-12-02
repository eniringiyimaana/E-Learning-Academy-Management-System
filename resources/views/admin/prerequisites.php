<?php /** @var array $rows @var array $courses */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Course prerequisites</h2><p class="mt-1 text-sm text-slate-500">Students must complete the required course before enrolling.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">Add prerequisite</h3><form method="post" action="<?= route('admin/prerequisite-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-3"><?= csrf_field() ?>
<select class="form-select" name="course_id" required><option value="">Course…</option><?php foreach ($courses as $c): ?><option value="<?= (int) $c['id'] ?>"><?= e($c['title']) ?></option><?php endforeach; ?></select>
<select class="form-select" name="prerequisite_course_id" required><option value="">Requires…</option><?php foreach ($courses as $c): ?><option value="<?= (int) $c['id'] ?>"><?= e($c['title']) ?></option><?php endforeach; ?></select>
<input class="form-input" type="number" name="minimum_score" value="50" placeholder="Minimum score"><button class="btn-primary sm:col-span-3"><?= icon('plus', 'h-4 w-4') ?> Save prerequisite</button></form></section>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Course</th><th>Requires</th><th>Minimum score</th><th></th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="4" class="p-10 text-center text-slate-500">No prerequisites configured.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td class="font-semibold"><?= e($row['course_title']) ?></td><td><?= e($row['required_title']) ?></td><td><?= (float) $row['minimum_score'] ?></td><td class="text-right"><form method="post" action="<?= route('admin/prerequisite-delete') ?>"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><button class="btn-ghost btn-sm text-rose-600">Remove</button></form></td></tr><?php endforeach; ?>
</tbody></table></div><div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'prerequisites']); ?></div></section>
