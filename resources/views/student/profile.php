<?php /** @var array $profile */ $errors = errors(); ?>
<div class="mb-7"><h2 class="text-2xl font-bold">My Profile</h2><p class="mt-1 text-sm text-slate-500">Keep your personal details up to date.</p></div>

<div class="grid gap-6 xl:grid-cols-[300px_1fr]">
  <aside class="card h-fit p-6 text-center">
    <div class="mx-auto grid h-24 w-24 place-items-center overflow-hidden rounded-2xl bg-brand-100 text-2xl font-bold text-brand-700">
      <?php if (!empty($profile['avatar'])): ?><img class="h-full w-full object-cover" src="<?= e(upload_url($profile['avatar'])) ?>" alt="Avatar"><?php else: ?><?= e(initials($profile['first_name'] . ' ' . $profile['last_name'])) ?><?php endif; ?>
    </div>
    <h3 class="mt-4 text-lg font-bold"><?= e($profile['first_name'] . ' ' . $profile['last_name']) ?></h3>
    <p class="text-sm text-brand-600">Student</p>
    <div class="mt-5 space-y-2 border-t border-slate-100 pt-5 text-left text-xs">
      <div class="flex justify-between"><span class="text-slate-400">Student ID</span><span class="font-mono font-semibold"><?= e($profile['student_id']) ?></span></div>
      <div class="flex justify-between"><span class="text-slate-400">Email</span><span class="font-semibold"><?= e($profile['email']) ?></span></div>
      <div class="flex justify-between"><span class="text-slate-400">Joined</span><span><?= e(date_fmt($profile['created_at'])) ?></span></div>
    </div>
  </aside>

  <section class="card p-6 sm:p-8">
    <h3 class="text-lg font-bold">Edit personal information</h3>
    <form method="post" action="<?= route('student/profile-save') ?>" enctype="multipart/form-data" class="mt-6 grid gap-5 sm:grid-cols-2">
      <?= csrf_field() ?>
      <div>
        <label class="form-label" for="first_name">First name *</label>
        <input class="form-input" id="first_name" name="first_name" value="<?= e($profile['first_name']) ?>" required>
        <?php if (isset($errors['first_name'])): ?><p class="form-error"><?= e($errors['first_name']) ?></p><?php endif; ?>
      </div>
      <div>
        <label class="form-label" for="last_name">Last name *</label>
        <input class="form-input" id="last_name" name="last_name" value="<?= e($profile['last_name']) ?>" required>
      </div>
      <div>
        <label class="form-label" for="phone">Phone *</label>
        <input class="form-input" id="phone" name="phone" value="<?= e($profile['phone']) ?>" required>
      </div>
      <div>
        <label class="form-label" for="date_of_birth">Date of birth</label>
        <input class="form-input" type="date" id="date_of_birth" name="date_of_birth" value="<?= e($profile['date_of_birth']) ?>">
      </div>
      <div>
        <label class="form-label" for="gender">Gender</label>
        <select class="form-select" id="gender" name="gender">
          <option value="">Prefer not to say</option>
          <?php foreach (['male' => 'Male', 'female' => 'Female', 'other' => 'Other'] as $key => $label): ?>
            <option value="<?= $key ?>" <?= ($profile['gender'] ?? '') === $key ? 'selected' : '' ?>><?= e($label) ?></option>
          <?php endforeach; ?>
        </select>
      </div>
      <div>
        <label class="form-label" for="education_level">Education level</label>
        <input class="form-input" id="education_level" name="education_level" value="<?= e($profile['education_level']) ?>">
      </div>
      <div>
        <label class="form-label" for="city">City</label>
        <input class="form-input" id="city" name="city" value="<?= e($profile['city']) ?>">
      </div>
      <div>
        <label class="form-label" for="country">Country</label>
        <input class="form-input" id="country" name="country" value="<?= e($profile['country']) ?>">
      </div>
      <div class="sm:col-span-2">
        <label class="form-label" for="address">Address</label>
        <input class="form-input" id="address" name="address" value="<?= e($profile['address']) ?>">
      </div>
      <div>
        <label class="form-label" for="guardian_name">Guardian / emergency contact</label>
        <input class="form-input" id="guardian_name" name="guardian_name" value="<?= e($profile['guardian_name']) ?>">
      </div>
      <div>
        <label class="form-label" for="guardian_phone">Guardian phone</label>
        <input class="form-input" id="guardian_phone" name="guardian_phone" value="<?= e($profile['guardian_phone']) ?>">
      </div>
      <div class="sm:col-span-2">
        <label class="form-label" for="bio">Short bio</label>
        <textarea class="form-textarea" id="bio" name="bio"><?= e($profile['bio']) ?></textarea>
      </div>
      <div class="sm:col-span-2">
        <label class="form-label" for="avatar">Profile photo</label>
        <input class="form-input" type="file" id="avatar" name="avatar" accept=".jpg,.jpeg,.png,.webp">
      </div>
      <div class="sm:col-span-2"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save changes</button></div>
    </form>
  </section>
</div>
