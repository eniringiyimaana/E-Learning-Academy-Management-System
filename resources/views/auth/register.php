<?php $errors = errors(); ?>
<div class="grid min-h-screen lg:grid-cols-2">
  <div class="relative hidden overflow-hidden lg:flex">
    <img src="<?= asset('images/auth-register.jpg') ?>" alt="" class="absolute inset-0 h-full w-full object-cover object-center">
    <div class="absolute inset-0 bg-gradient-to-br from-brand-800/95 via-brand-700/85 to-teal-700/80"></div>
    <div class="hero-pattern absolute inset-0"></div>
    <div class="relative z-10 flex h-full flex-col justify-between p-12 text-white">
      <a href="<?= route('home') ?>" class="flex items-center gap-3 text-xl font-bold text-white">
        <span class="grid h-11 w-11 place-items-center rounded-xl bg-white"><img class="h-10 w-10 object-contain" src="<?= asset('images/logo.png') ?>" alt="YCBN logo"></span>
        <?= e(config('app.name')) ?>
      </a>
      <div class="max-w-md">
        <p class="text-sm font-semibold uppercase tracking-widest text-gold-300">Admissions open</p>
        <h2 class="mt-4 font-serif text-4xl font-bold text-white leading-tight">Build the future you want</h2>
        <p class="mt-5 text-slate-100">Join the YCBN Career &amp; Leadership Academy — ongoing online programmes in digital skills, leadership and career development.</p>
        <div class="mt-7 flex flex-wrap gap-2 text-xs">
          <span class="rounded-full border border-white/40 bg-white/10 px-3 py-1">13 Dec 2026 – 31 Jan 2027</span>
          <span class="rounded-full border border-white/40 bg-white/10 px-3 py-1">Open to youth &amp; students</span>
        </div>
      </div>
      <p class="text-xs text-slate-200">&copy; <?= date('Y') ?> <?= e(config('app.name')) ?></p>
    </div>
  </div>

  <div class="flex items-center justify-center px-5 py-12 sm:px-10">
    <div class="w-full max-w-xl">
      <a href="<?= route('home') ?>" class="inline-flex items-center gap-2 text-brand-700 lg:hidden"><?= icon('arrow-left', 'h-4 w-4') ?> Back to website</a>
      <h1 class="mt-6 text-3xl font-bold text-slate-900">Create your account</h1>
      <p class="mt-2 text-sm text-slate-500">It takes less than a minute to get started.</p>

      <form method="post" class="card mt-7 grid gap-5 p-6 sm:grid-cols-2 sm:p-8">
        <?= csrf_field() ?>
        <div>
          <label class="form-label" for="first_name">First name *</label>
          <input class="form-input" id="first_name" name="first_name" value="<?= old('first_name') ?>" required>
          <?php if (isset($errors['first_name'])): ?><p class="form-error"><?= e($errors['first_name']) ?></p><?php endif; ?>
        </div>
        <div>
          <label class="form-label" for="last_name">Last name *</label>
          <input class="form-input" id="last_name" name="last_name" value="<?= old('last_name') ?>" required>
          <?php if (isset($errors['last_name'])): ?><p class="form-error"><?= e($errors['last_name']) ?></p><?php endif; ?>
        </div>
        <div>
          <label class="form-label" for="email">Email address *</label>
          <input class="form-input" type="email" id="email" name="email" value="<?= old('email') ?>" required>
          <?php if (isset($errors['email'])): ?><p class="form-error"><?= e($errors['email']) ?></p><?php endif; ?>
        </div>
        <div>
          <label class="form-label" for="phone">Phone number *</label>
          <input class="form-input" id="phone" name="phone" value="<?= old('phone') ?>" required>
          <?php if (isset($errors['phone'])): ?><p class="form-error"><?= e($errors['phone']) ?></p><?php endif; ?>
        </div>
        <div>
          <label class="form-label" for="city">City</label>
          <input class="form-input" id="city" name="city" value="<?= old('city') ?>">
        </div>
        <div>
          <label class="form-label" for="education_level">Education level</label>
          <select class="form-select" id="education_level" name="education_level">
            <?php foreach (['High School', 'Certificate', 'Diploma', 'Bachelor Degree', 'Masters Degree', 'Other'] as $level): ?>
              <option <?= old('education_level') === $level ? 'selected' : '' ?>><?= e($level) ?></option>
            <?php endforeach; ?>
          </select>
        </div>
        <div>
          <label class="form-label" for="password">Password *</label>
          <input class="form-input" type="password" id="password" name="password" minlength="8" required>
          <?php if (isset($errors['password'])): ?><p class="form-error"><?= e($errors['password']) ?></p><?php endif; ?>
          <p class="mt-1 text-[11px] text-slate-400">Minimum 8 characters</p>
        </div>
        <div>
          <label class="form-label" for="password_confirm">Confirm password *</label>
          <input class="form-input" type="password" id="password_confirm" name="password_confirm" minlength="8" required>
          <?php if (isset($errors['password_confirm'])): ?><p class="form-error"><?= e($errors['password_confirm']) ?></p><?php endif; ?>
        </div>
        <div class="sm:col-span-2">
          <button class="btn-primary btn-block" type="submit"><?= icon('user', 'h-4 w-4') ?> Create student account</button>
        </div>
      </form>

      <p class="mt-6 text-center text-sm text-slate-500">
        Already registered? <a href="<?= route('login') ?>" class="font-semibold text-brand-700 hover:underline">Sign in</a>
      </p>
    </div>
  </div>
</div>
