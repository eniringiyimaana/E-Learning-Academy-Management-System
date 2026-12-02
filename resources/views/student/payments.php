<?php /** @var array $rows $enrollable */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Payments &amp; Enrollment</h2><p class="mt-1 text-sm text-slate-500">Pay online instantly, or submit a manual payment reference for verification.</p></div>

<?php if ($enrollable): ?>
<section class="card mb-7 p-6">
  <h3 class="text-lg font-bold">Pay online</h3>
  <p class="mt-1 text-sm text-slate-500">Sandbox checkout works offline. Stripe Checkout is used when the academy configures live keys.</p>
  <div class="mt-4 grid gap-3 sm:grid-cols-2">
    <?php foreach ($enrollable as $row): ?>
      <form method="post" action="<?= route('payment/gateway/checkout') ?>" class="flex items-center justify-between rounded-xl border border-slate-100 p-4"><?= csrf_field() ?><input type="hidden" name="enrollment_id" value="<?= (int) $row['enrollment_id'] ?>"><div><p class="font-semibold"><?= e($row['title']) ?></p><p class="text-xs text-slate-500"><?= e(money($row['price'])) ?></p></div><div class="flex items-center gap-2"><input class="form-input h-9 w-28" name="coupon" placeholder="Coupon"><button class="btn-primary btn-sm">Checkout</button></div></form>
    <?php endforeach; ?>
  </div>
</section>
<?php endif; ?>

<?php if ($enrollable): ?>
<section class="card mb-8 p-6">
  <h3 class="text-lg font-bold">Submit a payment reference</h3>
  <div class="alert alert-info mt-3"><?= icon('info', 'mt-0.5 h-5 w-5 shrink-0') ?><span><?= e(setting('payment_instructions', '')) ?></span></div>
  <form method="post" enctype="multipart/form-data" class="mt-6 grid gap-5 md:grid-cols-2">
    <?= csrf_field() ?>
    <div>
      <label class="form-label" for="course_id">Course</label>
      <select class="form-select" id="course_id" name="course_id" required>
        <?php foreach ($enrollable as $row): ?><option value="<?= (int) $row['course_id'] ?>"><?= e($row['title']) ?> — <?= e(money($row['price'])) ?></option><?php endforeach; ?>
      </select>
    </div>
    <div>
      <label class="form-label" for="reference">Transaction reference *</label>
      <input class="form-input" id="reference" name="reference" placeholder="e.g. PAY-2026-000123" required>
    </div>
    <div>
      <label class="form-label" for="method">Payment method</label>
      <select class="form-select" id="method" name="method">
        <option value="bank_transfer">Bank transfer</option>
        <option value="mobile_money">Mobile money</option>
        <option value="cash">Cash</option>
        <option value="card">Card</option>
      </select>
    </div>
    <div>
      <label class="form-label" for="transaction_date">Transaction date</label>
      <input class="form-input" type="date" id="transaction_date" name="transaction_date" value="<?= date('Y-m-d') ?>">
    </div>
    <div>
      <label class="form-label" for="payer_name">Name on payment</label>
      <input class="form-input" id="payer_name" name="payer_name" value="<?= e(user()['first_name'] . ' ' . user()['last_name']) ?>">
    </div>
    <div>
      <label class="form-label" for="payer_phone">Phone used</label>
      <input class="form-input" id="payer_phone" name="payer_phone" value="<?= e(user()['phone'] ?? '') ?>">
    </div>
    <div class="md:col-span-2">
      <label class="form-label" for="proof">Payment proof (optional)</label>
      <input class="form-input" type="file" id="proof" name="proof" accept=".pdf,.jpg,.jpeg,.png">
    </div>
    <div class="md:col-span-2"><button class="btn-primary" type="submit"><?= icon('send', 'h-4 w-4') ?> Submit for verification</button></div>
  </form>
</section>
<?php endif; ?>

<section class="card">
  <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Transaction History</h3></div>
  <?php partial('table_filters', ['fields' => $filterFields]); ?>
  <div class="table-wrap rounded-none border-0">
    <table class="table-academy">
      <thead><tr><th>Reference</th><th>Course</th><th>Amount</th><th>Method</th><th>Date</th><th>Status</th><th>Receipt</th></tr></thead>
      <tbody>
        <?php if (!$rows): ?><tr><td colspan="7" class="p-8 text-center text-slate-500">No payments recorded.</td></tr><?php endif; ?>
        <?php foreach ($rows as $row): ?>
          <tr>
            <td class="font-mono text-xs font-semibold"><?= e($row['reference_number']) ?></td>
            <td><?= e($row['course_title'] ?: 'Course') ?></td>
            <td class="font-semibold"><?= e(money($row['amount'])) ?></td>
            <td class="capitalize text-slate-500"><?= e(str_replace('_', ' ', $row['method'])) ?></td>
            <td class="text-slate-500"><?= e(date_fmt($row['transaction_date'])) ?></td>
            <td><?= status_badge($row['status']) ?></td>
            <td><?php if ($row['status'] === 'verified'): ?><a class="text-xs font-semibold text-brand-700 hover:underline" href="<?= route('payment/gateway/receipt', ['payment_id' => $row['id']]) ?>"><?= e($row['receipt_number'] ?? 'Receipt') ?></a><?php else: ?><span class="text-xs text-slate-400">Pending</span><?php endif; ?></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'payments']); ?></div>
</section>
