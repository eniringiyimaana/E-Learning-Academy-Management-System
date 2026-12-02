<?php /** @var array $rows @var array $payments */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Installment plans</h2><p class="mt-1 text-sm text-slate-500">Split an online payment into scheduled parts.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">Add installment</h3><form method="post" action="<?= route('admin/installment-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-4"><?= csrf_field() ?>
<select class="form-select" name="payment_id" required><option value="">Payment…</option><?php foreach ($payments as $p): ?><option value="<?= (int) $p['id'] ?>"><?= e($p['reference_number'] . ' — ' . $p['student_name']) ?></option><?php endforeach; ?></select>
<input class="form-input" type="number" name="sequence" value="1" min="1"><input class="form-input" type="number" step="0.01" name="amount" placeholder="Amount" required><input class="form-input" type="date" name="due_date"><button class="btn-primary sm:col-span-4"><?= icon('plus', 'h-4 w-4') ?> Save installment</button></form></section>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Payment</th><th>Student</th><th>#</th><th>Amount</th><th>Due</th><th>Status</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No installments yet.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td class="font-semibold"><?= e($row['reference_number']) ?></td><td><?= e($row['student_name']) ?></td><td><?= (int) $row['sequence'] ?></td><td><?= money($row['amount']) ?></td><td><?= date_fmt($row['due_date']) ?></td><td><?= status_badge($row['status']) ?></td></tr><?php endforeach; ?>
</tbody></table></div><div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'installments']); ?></div></section>
