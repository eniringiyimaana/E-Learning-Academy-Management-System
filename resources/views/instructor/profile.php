<?php /** @var array $profile */ $errors = errors(); ?>
<div class="mb-7">
  <h2 class="text-2xl font-bold">My Profile</h2>
  <p class="mt-1 text-sm text-slate-500">Keep your professional details up to date.</p>
</div>
<div class="grid gap-6 xl:grid-cols-[300px_1fr]">
  <aside class="card h-fit p-6 text-center">
    <div class="mx-auto grid h-24 w-24 place-items-center overflow-hidden rounded-2xl bg-brand-100 text-2xl font-bold text-brand-700">
      <?php if (!empty($profile['avatar'])): ?>
        <img class="h-full w-full object-cover" src="<?= e(upload_url($profile['avatar'])) ?>" alt="Profile photo">
      <?php else: ?>
        <?= e(initials($profile['first_name'] . ' ' . $profile['last_name'])) ?>
      <?php endif; ?>
    </div>
    <h3 class="mt-4 text-lg font-bold"><?= e($profile['first_name'] . ' ' . $profile['last_name']) ?></h3>
    <p class="text-sm text-brand-600"><?= e($profile['specialization'] ?: 'Instructor') ?></p>
    <div class="mt-5 space-y-2 border-t border-slate-100 pt-5 text-left text-xs">
      <div class="flex justify-between"><span class="text-slate-400">Employee ID</span><span class="font-mono font-semibold"><?= e($profile['employee_id']) ?></span></div>
      <div class="flex justify-between"><span class="text-slate-400">Email</span><span class="font-semibold"><?= e($profile['email']) ?></span></div>
      <div class="flex justify-between"><span class="text-slate-400">Experience</span><span><?= (int) $profile['years_experience'] ?> years</span></div>
    </div>
  </aside>

  <section class="card p-6 sm:p-8">
    <h3 class="text-lg font-bold">Edit professional information</h3>
    <p class="mt-1 text-xs text-slate-500">Your employee ID is issued by the administrator and cannot be changed here.</p>
    <form method="post" action="<?= route('instructor/profile-save') ?>" enctype="multipart/form-data" class="mt-6 grid gap-5 sm:grid-cols-2">
      <?= csrf_field() ?>
      <div>
        <label class="form-label" for="first_name">First name *</label>
        <input class="form-input" id="first_name" name="first_name" value="<?= old('first_name', (string) $profile['first_name']) ?>" required>
        <?php if (isset($errors['first_name'])): ?><p class="form-error"><?= e($errors['first_name']) ?></p><?php endif; ?>
      </div>
      <div>
        <label class="form-label" for="last_name">Last name *</label>
        <input class="form-input" id="last_name" name="last_name" value="<?= old('last_name', (string) $profile['last_name']) ?>" required>
        <?php if (isset($errors['last_name'])): ?><p class="form-error"><?= e($errors['last_name']) ?></p><?php endif; ?>
      </div>
      <div>
        <label class="form-label" for="email">Email *</label>
        <input class="form-input" type="email" id="email" name="email" value="<?= old('email', (string) $profile['email']) ?>" required>
        <?php if (isset($errors['email'])): ?><p class="form-error"><?= e($errors['email']) ?></p><?php endif; ?>
      </div>
      <div>
        <label class="form-label" for="phone">Phone</label>
        <input class="form-input" id="phone" name="phone" value="<?= old('phone', (string) ($profile['phone'] ?? '')) ?>">
        <?php if (isset($errors['phone'])): ?><p class="form-error"><?= e($errors['phone']) ?></p><?php endif; ?>
      </div>
      <div>
        <label class="form-label" for="specialization">Specialization</label>
        <input class="form-input" id="specialization" name="specialization" value="<?= old('specialization', (string) ($profile['specialization'] ?? '')) ?>" placeholder="e.g. Career Guidance, AI Skills">
        <?php if (isset($errors['specialization'])): ?><p class="form-error"><?= e($errors['specialization']) ?></p><?php endif; ?>
      </div>
      <div>
        <label class="form-label" for="years_experience">Experience (years)</label>
        <input class="form-input" type="number" min="0" max="60" id="years_experience" name="years_experience" value="<?= old('years_experience', (string) (int) ($profile['years_experience'] ?? 0)) ?>">
      </div>
      <div class="sm:col-span-2">
        <label class="form-label" for="qualifications">Qualifications</label>
        <textarea class="form-textarea" id="qualifications" name="qualifications" rows="3" placeholder="Degrees, certifications and professional training"><?= old('qualifications', (string) ($profile['qualifications'] ?? '')) ?></textarea>
        <?php if (isset($errors['qualifications'])): ?><p class="form-error"><?= e($errors['qualifications']) ?></p><?php endif; ?>
      </div>
      <div class="sm:col-span-2">
        <label class="form-label" for="bio">Biography</label>
        <textarea class="form-textarea" id="bio" name="bio" rows="5" placeholder="Tell students about your background and teaching approach"><?= old('bio', (string) ($profile['bio'] ?? '')) ?></textarea>
        <?php if (isset($errors['bio'])): ?><p class="form-error"><?= e($errors['bio']) ?></p><?php endif; ?>
      </div>
      <div class="sm:col-span-2">
        <label class="form-label" for="avatar">Profile photo</label>
        <input class="form-input" type="file" id="avatar" name="avatar" accept=".jpg,.jpeg,.png,.webp">
        <p class="mt-1 text-[11px] text-slate-400">Optional. JPG, PNG or WebP, up to <?= (int) round((int) config('app.uploads.max_size', 15 * 1024 * 1024) / 1048576) ?> MB.</p>
      </div>
      <div class="sm:col-span-2"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save changes</button></div>
    </form>
  </section>
</div>
