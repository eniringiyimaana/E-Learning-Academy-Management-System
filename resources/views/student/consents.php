<?php /** @var array $consents @var array $requests */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Privacy &amp; consent</h2><p class="mt-1 text-sm text-slate-500">Control how the academy uses your data.</p></div>
<section class="card p-6"><form method="post" action="<?= route('student/consents') ?>" class="space-y-4"><?= csrf_field() ?>
  <label class="flex items-center gap-3 text-sm"><input type="checkbox" name="terms" value="1" <?= !empty($consents['terms']) ? 'checked' : '' ?>> I accept the <a class="text-brand-700 underline" href="<?= route('terms') ?>">terms of service</a>.</label>
  <label class="flex items-center gap-3 text-sm"><input type="checkbox" name="privacy" value="1" <?= !empty($consents['privacy']) ? 'checked' : '' ?>> I have read the <a class="text-brand-700 underline" href="<?= route('privacy') ?>">privacy policy</a>.</label>
  <label class="flex items-center gap-3 text-sm"><input type="checkbox" name="marketing" value="1" <?= !empty($consents['marketing']) ? 'checked' : '' ?>> Send me occasional academy updates by email.</label>
  <button class="btn-primary"><?= icon('check', 'h-4 w-4') ?> Save preferences</button>
</form></section>
<section class="card mt-7 p-6"><h3 class="font-bold">Data requests</h3><p class="mt-1 text-sm text-slate-500">Request a copy of your data or anonymisation of your account.</p>
  <form method="post" action="<?= route('student/data-request') ?>" class="mt-4 flex flex-wrap gap-3"><?= csrf_field() ?><select class="form-select w-48" name="type"><option value="export">Export my data</option><option value="delete">Delete my data</option></select><button class="btn-outline">Submit request</button></form>
  <div class="mt-5 divide-y divide-slate-100"><?php foreach ($requests as $r): ?><div class="flex justify-between py-3 text-sm"><span><?= e(ucfirst($r['type'])) ?> request · <?= date_fmt($r['created_at'], true) ?></span><span class="chip"><?= e($r['status']) ?></span></div><?php endforeach; ?></div>
</section>
