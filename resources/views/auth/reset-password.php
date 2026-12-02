<?php $errors = errors(); ?>
<div class="flex min-h-screen items-center justify-center px-5 py-12">
  <div class="card w-full max-w-md p-7 sm:p-9">
    <a href="<?= route('login') ?>" class="inline-flex items-center gap-2 text-sm text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Back to sign in</a>
    <h1 class="mt-6 text-2xl font-bold text-slate-900">Choose a new password</h1>
    <p class="mt-2 text-sm leading-6 text-slate-500">Resetting the password for <strong class="text-slate-700"><?= e($reset['email']) ?></strong>. Use at least 8 characters.</p>

    <form method="post" class="mt-7 space-y-5">
      <?= csrf_field() ?>
      <input type="hidden" name="token" value="<?= e($token) ?>">
      <div>
        <label class="form-label" for="password">New password</label>
        <input class="form-input" type="password" id="password" name="password" minlength="8" autocomplete="new-password" required>
        <?php if (isset($errors['password'])): ?><p class="form-error"><?= e($errors['password']) ?></p><?php endif; ?>
      </div>
      <div>
        <label class="form-label" for="password_confirm">Confirm new password</label>
        <input class="form-input" type="password" id="password_confirm" name="password_confirm" minlength="8" autocomplete="new-password" required>
        <?php if (isset($errors['password_confirm'])): ?><p class="form-error"><?= e($errors['password_confirm']) ?></p><?php endif; ?>
      </div>
      <button class="btn-primary btn-block" type="submit">Save new password</button>
    </form>

    <p class="mt-6 rounded-xl bg-slate-50 p-3 text-xs leading-5 text-slate-500">This link can only be used once and expires 30 minutes after it was generated.</p>
  </div>
</div>
