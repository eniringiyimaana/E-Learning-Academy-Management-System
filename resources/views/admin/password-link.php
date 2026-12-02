<div class="mb-7">
  <a href="<?= route('admin/entity&entity=' . $link['entity']) ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Back to <?= e($link['entity']) ?></a>
  <h2 class="mt-2 text-2xl font-bold">Password reset link</h2>
  <p class="mt-1 text-sm text-slate-500">Generated for <strong><?= e($link['email']) ?></strong>. Valid until <?= e(date_fmt($link['expires_at'])) ?>.</p>
</div>

<div class="card max-w-3xl p-6 sm:p-8">
  <div class="rounded-xl border border-amber-200 bg-amber-50 p-4 text-sm leading-6 text-amber-900">
    <p class="font-semibold">Copy this link and share it directly with the account owner.</p>
    <p class="mt-1">It works once, expires in 30 minutes, and lets the user choose their own password. No password is stored or displayed in plain text.</p>
  </div>

  <label class="form-label mt-6" for="password-link">Single-use link</label>
  <input class="form-input text-xs" id="password-link" value="<?= e($link['url']) ?>" readonly>
  <div class="mt-4 flex flex-wrap gap-3">
    <button class="btn-primary" type="button" onclick="var input=document.getElementById('password-link');input.select();document.execCommand('copy');this.textContent='Copied'"><?= icon('key', 'h-4 w-4') ?> Copy link</button>
    <a class="btn-ghost" href="<?= e($link['url']) ?>" target="_blank" rel="noopener">Open link</a>
  </div>
</div>
