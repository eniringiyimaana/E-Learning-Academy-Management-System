<?php /** @var array $rows @var array $students @var array $parents */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Parent links</h2><p class="mt-1 text-sm text-slate-500">Give parent accounts read-only access to a student's progress.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">Link a parent</h3><form method="post" action="<?= route('admin/parent-link-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-4"><?= csrf_field() ?>
<select class="form-select" name="student_id" required><option value="">Student…</option><?php foreach ($students as $s): ?><option value="<?= (int) $s['id'] ?>"><?= e($s['name']) ?></option><?php endforeach; ?></select>
<select class="form-select" name="parent_id" required><option value="">Parent account…</option><?php foreach ($parents as $p): ?><option value="<?= (int) $p['id'] ?>"><?= e($p['name']) ?></option><?php endforeach; ?></select>
<input class="form-input" name="relationship" value="Parent"><select class="form-select" name="status"><option value="active">Active</option><option value="revoked">Revoked</option></select><button class="btn-primary sm:col-span-4"><?= icon('plus', 'h-4 w-4') ?> Save link</button></form></section>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Student</th><th>Parent</th><th>Relationship</th><th>Status</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="4" class="p-10 text-center text-slate-500">No parent links yet.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td class="font-semibold"><?= e($row['student_name']) ?><span class="block text-xs text-slate-400"><?= e($row['student_email']) ?></span></td><td><?= e($row['parent_name']) ?><span class="block text-xs text-slate-400"><?= e($row['parent_email']) ?></span></td><td><?= e($row['relationship']) ?></td><td><?= status_badge($row['status']) ?></td></tr><?php endforeach; ?>
</tbody></table></div><div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'links']); ?></div></section>
