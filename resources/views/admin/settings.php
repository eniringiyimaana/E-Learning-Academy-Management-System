<?php /** @var array $settings */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">System Settings</h2><p class="mt-1 text-sm text-slate-500">Configure Academy details, finance text, certificates and social links.</p></div>
<form method="post" action="<?= route('admin/settings-save') ?>" class="card grid gap-5 p-6 sm:p-8 sm:grid-cols-2">
  <?= csrf_field() ?>
  <?php foreach ($settings as $setting): ?>
    <div class="<?= $setting['type'] === 'textarea' ? 'sm:col-span-2' : '' ?>">
      <label class="form-label" for="s-<?= e($setting['key']) ?>"><?= e($setting['label']) ?> <span class="text-xs font-normal text-slate-400">(<?= e($setting['group']) ?>)</span></label>
      <?php if ($setting['type'] === 'textarea'): ?>
        <textarea class="form-textarea" id="s-<?= e($setting['key']) ?>" name="<?= e($setting['key']) ?>"><?= e($setting['value']) ?></textarea>
      <?php else: ?>
        <input class="form-input" type="text" id="s-<?= e($setting['key']) ?>" name="<?= e($setting['key']) ?>" value="<?= e($setting['value']) ?>">
      <?php endif; ?>
    </div>
  <?php endforeach; ?>
  <div class="sm:col-span-2"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save all settings</button></div>
</form>
