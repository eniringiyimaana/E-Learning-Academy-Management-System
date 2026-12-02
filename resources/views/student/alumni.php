<?php /** @var array|null $profile */ $p = $profile ?? []; ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Alumni profile</h2><p class="mt-1 text-sm text-slate-500">Share where you are now with the Academy community.</p></div>
<section class="card p-6"><form method="post" action="<?= route('student/alumni') ?>" class="grid gap-5 sm:grid-cols-2"><?= csrf_field() ?>
  <div><label class="form-label">Graduation year</label><input class="form-input" type="number" name="graduation_year" value="<?= e($p['graduation_year'] ?? date('Y')) ?>"></div>
  <div><label class="form-label">Employment status</label><select class="form-select" name="employment_status"><?php foreach (['employed' => 'Employed', 'self_employed' => 'Self employed', 'studying' => 'Studying', 'unemployed' => 'Seeking opportunities'] as $key => $label): ?><option value="<?= $key ?>" <?= ($p['employment_status'] ?? '') === $key ? 'selected' : '' ?>><?= $label ?></option><?php endforeach; ?></select></div>
  <div><label class="form-label">Employer</label><input class="form-input" name="employer" value="<?= e($p['employer'] ?? '') ?>"></div>
  <div><label class="form-label">Job title</label><input class="form-input" name="job_title" value="<?= e($p['job_title'] ?? '') ?>"></div>
  <div class="sm:col-span-2"><label class="form-label">LinkedIn or website</label><input class="form-input" name="linkedin" value="<?= e($p['linkedin'] ?? '') ?>"></div>
  <div class="sm:col-span-2"><label class="form-label">Short biography</label><textarea class="form-textarea" name="bio" rows="4"><?= e($p['bio'] ?? '') ?></textarea></div>
  <label class="flex items-center gap-2 text-sm sm:col-span-2"><input type="checkbox" name="is_public" value="1" <?= ($p['is_public'] ?? 1) ? 'checked' : '' ?>> Show my profile in the public alumni directory</label>
  <div class="sm:col-span-2"><button class="btn-primary"><?= icon('check', 'h-4 w-4') ?> Save profile</button> <?php if ($profile): ?><span class="chip ml-3"><?= e($profile['status']) ?></span><?php endif; ?></div>
</form></section>
