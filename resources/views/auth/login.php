<?php $errors = errors(); ?>
<div class="grid min-h-screen lg:grid-cols-2">
  <div class="relative hidden overflow-hidden lg:flex">
    <img src="<?= asset('images/auth-login.jpg') ?>" alt="" class="absolute inset-0 h-full w-full object-cover object-center">
    <div class="absolute inset-0 bg-gradient-to-br from-brand-800/95 via-brand-700/85 to-teal-700/80"></div>
    <div class="hero-pattern absolute inset-0"></div>
    <div class="relative z-10 flex h-full flex-col justify-between p-12 text-white">
      <a href="<?= route('home') ?>" class="flex items-center gap-3 text-xl font-bold text-white">
        <span class="grid h-11 w-11 place-items-center rounded-xl bg-white"><img class="h-10 w-10 object-contain" src="<?= asset('images/logo.png') ?>" alt="YCBN logo"></span>
        <?= e(config('app.name')) ?>
      </a>
      <div class="max-w-md">
        <h2 class="font-serif text-4xl font-bold text-white leading-tight">Build your skills.<br>Explore your future.</h2>
        <p class="mt-5 text-slate-100">Pick up where you left off. Your learning areas, materials, assignments and results are all in one place.</p>
        <div class="mt-8 space-y-3 text-sm">
          <?php foreach (['Track your learning progress', 'Submit assignments and take exams', 'Download verified certificates'] as $item): ?>
            <p class="flex items-center gap-3"><?= icon('check-circle', 'h-5 w-5 text-gold-300') ?> <?= e($item) ?></p>
          <?php endforeach; ?>
        </div>
      </div>
      <p class="text-xs text-slate-200">&copy; <?= date('Y') ?> <?= e(config('app.name')) ?></p>
    </div>
  </div>

  <div class="flex items-center justify-center px-5 py-12 sm:px-10">
    <div class="w-full max-w-md">
      <a href="<?= route('home') ?>" class="inline-flex items-center gap-2 text-brand-700 lg:hidden"><?= icon('arrow-left', 'h-4 w-4') ?> Back to website</a>
      <h1 class="mt-6 text-3xl font-bold text-slate-900">Welcome back</h1>
      <p class="mt-2 text-sm text-slate-500">Sign in to access your learning portal.</p>

      <form method="post" class="mt-8 space-y-5">
        <?= csrf_field() ?>
        <div>
          <label class="form-label" for="email">Email address</label>
          <input class="form-input" type="email" id="email" name="email" value="<?= old('email') ?>" autocomplete="username" required>
        </div>
        <div>
          <div class="flex items-center justify-between">
            <label class="form-label" for="password">Password</label>
            <a href="<?= route('forgot-password') ?>" class="text-xs font-semibold text-brand-700 hover:underline">Forgot password?</a>
          </div>
          <input class="form-input" type="password" id="password" name="password" autocomplete="current-password" required>
        </div>
        <button class="btn-primary btn-block" type="submit"><?= icon('lock', 'h-4 w-4') ?> Sign in securely</button>
      </form>

      <p class="mt-6 text-center text-sm text-slate-500">
        New to the Academy? <a href="<?= route('register') ?>" class="font-semibold text-brand-700 hover:underline">Create an account</a>
      </p>
      <div class="mt-8 rounded-xl border border-slate-200 bg-slate-50 p-4 text-xs leading-5 text-slate-500">
        <p class="font-semibold text-slate-700">Demo accounts</p>
        <p class="mt-1">Administrator: <strong>admin@ycbn.org</strong> / Admin@123</p>
        <p>Instructor: <strong>sarah.wanjiku@ycbn.org</strong> / Instructor@123</p>
        <p>Student: <strong>brian.okello@ycbn.org</strong> / Student@123</p>
      </div>
    </div>
  </div>
</div>
