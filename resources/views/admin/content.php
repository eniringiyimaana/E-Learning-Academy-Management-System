<?php /** @var array $settings */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Website Content</h2><p class="mt-1 text-sm text-slate-500">Edit the information shown on the public Academy website.</p></div>
<form method="post" action="<?= route('admin/settings-save') ?>" class="card grid gap-5 p-6 sm:p-8">
  <?= csrf_field() ?><input type="hidden" name="return" value="content">
  <?php foreach ($settings as $setting): ?>
    <div class="<?= $setting['type'] === 'textarea' ? 'sm:col-span-2' : '' ?>">
      <label class="form-label" for="s-<?= e($setting['key']) ?>"><?= e($setting['label']) ?></label>
      <?php if ($setting['type'] === 'textarea'): ?>
        <textarea class="form-textarea" id="s-<?= e($setting['key']) ?>" name="<?= e($setting['key']) ?>"><?= e($setting['value']) ?></textarea>
      <?php else: ?>
        <input class="form-input" type="<?= $setting['type'] === 'email' ? 'email' : 'text' ?>" id="s-<?= e($setting['key']) ?>" name="<?= e($setting['key']) ?>" value="<?= e($setting['value']) ?>">
      <?php endif; ?>
      <p class="mt-1 font-mono text-[10px] text-slate-400"><?= e($setting['key']) ?></p>
    </div>
  <?php endforeach; ?>
  <div class="sm:col-span-2"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save website content</button></div>
</form>
