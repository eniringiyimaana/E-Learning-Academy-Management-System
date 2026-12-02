<?php /** @var array $payment @var array $course @var array $installments */ ?>
<div class="mx-auto max-w-2xl"><div class="mb-7"><h1 class="text-2xl font-bold">Secure checkout</h1><p class="mt-1 text-sm text-slate-500"><?= e($course['title']) ?> · Reference <?= e($payment['reference_number']) ?></p></div>
<section class="card p-6">
  <div class="flex items-center justify-between border-b border-slate-100 pb-5"><span class="text-sm text-slate-500">Amount due</span><span class="text-2xl font-bold"><?= money($payment['amount']) ?></span></div>
  <?php if ($payment['discount_amount'] > 0): ?><p class="mt-3 text-sm text-emerald-700">Coupon <?= e($payment['coupon_code']) ?> saved <?= money($payment['discount_amount']) ?>.</p><?php endif; ?>
  <?php if ($installments): ?>
  <h3 class="mt-6 font-bold">Choose an installment</h3>
  <?php foreach ($installments as $in): ?><?php if ($in['status'] !== 'pending') continue; ?>
  <form method="post" action="<?= route('payment/gateway/process') ?>" class="mt-3 flex items-center justify-between rounded-xl border border-slate-100 p-4"><?= csrf_field() ?><input type="hidden" name="payment_id" value="<?= (int) $payment['id'] ?>"><input type="hidden" name="installment_id" value="<?= (int) $in['id'] ?>"><div><p class="font-semibold">Installment <?= (int) $in['sequence'] ?></p><p class="text-xs text-slate-500">Due <?= date_fmt($in['due_date']) ?></p></div><div class="flex items-center gap-3"><span class="font-bold"><?= money($in['amount']) ?></span><button class="btn-primary btn-sm">Pay now</button></div></form>
  <?php endforeach; ?>
  <?php else: ?>
  <form method="post" action="<?= route('payment/gateway/process') ?>" class="mt-6 space-y-4"><?= csrf_field() ?><input type="hidden" name="payment_id" value="<?= (int) $payment['id'] ?>">
    <div><label class="form-label">Card number</label><input class="form-input" name="card_number" inputmode="numeric" placeholder="4242 4242 4242 4242" value="4242424242424242" required></div>
    <div class="grid grid-cols-2 gap-4"><div><label class="form-label">Expiry</label><input class="form-input" name="expiry" placeholder="12/29" value="12/29" required></div><div><label class="form-label">CVC</label><input class="form-input" name="cvc" placeholder="123" value="123" required></div></div>
    <p class="text-xs text-slate-500">Sandbox mode: no real card is charged. Configure Stripe keys in Admin → Payment gateways for live Checkout.</p>
    <button class="btn-primary w-full"><?= icon('lock', 'h-4 w-4') ?> Pay <?= money($payment['amount']) ?></button>
  </form>
  <?php endif; ?>
</section></div>
