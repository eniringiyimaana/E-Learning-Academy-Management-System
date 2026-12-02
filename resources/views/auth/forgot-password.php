<?php $errors = errors(); ?>
<div class="flex min-h-screen items-center justify-center px-5 py-12">
  <div class="card w-full max-w-md p-7 sm:p-9">
    <a href="<?= route('home') ?>" class="inline-flex items-center gap-2 text-sm text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Back to website</a>
    <h1 class="mt-6 text-2xl font-bold text-slate-900">Forgot your password?</h1>
    <p class="mt-2 text-sm leading-6 text-slate-500">Enter the email you registered with. We will prepare a single-use link that lets you choose a new password.</p>

    <?php if ($sent): ?>
      <div class="mt-6 rounded-xl border border-emerald-200 bg-emerald-50 p-4 text-sm text-emerald-800">
        <p class="font-semibold">Reset link ready.</p>
        <p class="mt-1"><?= $mailSent ? 'Check your inbox for the link.' : 'Email delivery is not configured on this installation. Ask the academy for the link, or copy the local link below.' ?></p>
        <?php if ($link !== ''): ?>
          <p class="mt-3 text-xs text-emerald-700">Local/demo link — expires in 30 minutes:</p>
          <input class="form-input mt-1 text-xs" id="reset-link" value="<?= e($link) ?>" readonly>
          <button class="btn-outline btn-sm mt-3" type="button" onclick="document.getElementById('reset-link').select();document.execCommand('copy');this.textContent='Copied'">Copy link</button>
        <?php endif; ?>
      </div>
    <?php endif; ?>

    <form method="post" class="mt-7 space-y-5">
      <?= csrf_field() ?>
      <div>
        <label class="form-label" for="email">Email address</label>
        <input class="form-input" type="email" id="email" name="email" value="<?= e($email) ?>" autocomplete="email" required>
        <?php if (isset($errors['email'])): ?><p class="form-error"><?= e($errors['email']) ?></p><?php endif; ?>
      </div>
      <button class="btn-primary btn-block" type="submit">Continue</button>
    </form>

    <p class="mt-6 text-center text-sm text-slate-500">Remembered it? <a href="<?= route('login') ?>" class="font-semibold text-brand-700 hover:underline">Sign in</a></p>
  </div>
</div>
