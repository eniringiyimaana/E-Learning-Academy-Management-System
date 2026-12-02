<?php /** @var array $payment @var array|null $course */ ?>
<div class="mx-auto max-w-xl"><section class="card p-10 text-center">
  <span class="mx-auto grid h-14 w-14 place-items-center rounded-full bg-emerald-50 text-emerald-600"><?= icon('check-circle', 'h-8 w-8') ?></span>
  <h1 class="mt-5 text-2xl font-bold">Payment received</h1>
  <p class="mt-2 text-sm text-slate-500">Your payment for <?= e($course['title'] ?? 'your course') ?> has been confirmed. Course access is active.</p>
  <div class="mx-auto mt-6 max-w-sm space-y-2 text-left text-sm"><div class="flex justify-between"><span class="text-slate-500">Reference</span><span class="font-semibold"><?= e($payment['reference_number']) ?></span></div><div class="flex justify-between"><span class="text-slate-500">Amount</span><span class="font-semibold"><?= money($payment['amount']) ?></span></div><div class="flex justify-between"><span class="text-slate-500">Receipt</span><span class="font-semibold"><?= e($payment['receipt_number'] ?? '—') ?></span></div><div class="flex justify-between"><span class="text-slate-500">Gateway</span><span class="font-semibold"><?= e($payment['gateway']) ?></span></div></div>
  <div class="mt-8 flex justify-center gap-3"><a class="btn-primary" href="<?= route('payment/gateway/receipt', ['payment_id' => $payment['id']]) ?>">Print receipt</a><a class="btn-outline" href="<?= route('student/courses') ?>">Go to my courses</a></div>
</section></div>
