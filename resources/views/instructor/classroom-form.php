<?php /** @var array $session $courses */ $errors = errors(); $s = $session ?? []; ?>
<div class="mb-6">
  <a class="inline-flex items-center gap-1 text-xs font-semibold text-brand-600 hover:underline" href="<?= route('instructor/classroom') ?>"><?= icon('arrow-left', 'h-4 w-4') ?> All live classes</a>
  <h2 class="mt-2 text-2xl font-bold">Edit Live Class</h2>
  <p class="mt-1 text-sm text-slate-500">Session #<?= (int) ($s['id'] ?? 0) ?> · <?= e($s['course_title'] ?? '') ?></p>
</div>

<form method="post" action="<?= route('classroom/update') ?>" class="card p-6 sm:p-8">
  <?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) ($s['id'] ?? 0) ?>">
  <div class="grid gap-5 sm:grid-cols-2">
    <div class="sm:col-span-2">
      <label class="form-label" for="title">Session title *</label>
      <input class="form-input" id="title" name="title" value="<?= e($s['title'] ?? '') ?>" required>
      <?php if (!empty($errors['title'])): ?><p class="mt-1 text-xs text-rose-600"><?= e($errors['title']) ?></p><?php endif; ?>
    </div>
    <div>
      <label class="form-label" for="course_id">Course *</label>
      <select class="form-select" id="course_id" name="course_id" required>
        <?php foreach ($courses as $course): ?>
          <option value="<?= (int) $course['id'] ?>" <?= (int) ($s['course_id'] ?? 0) === (int) $course['id'] ? 'selected' : '' ?>><?= e($course['title']) ?></option>
        <?php endforeach; ?>
      </select>
      <?php if (!empty($errors['course_id'])): ?><p class="mt-1 text-xs text-rose-600"><?= e($errors['course_id']) ?></p><?php endif; ?>
    </div>
    <div>
      <label class="form-label" for="scheduled_at">Date and time</label>
      <input class="form-input" type="datetime-local" id="scheduled_at" name="scheduled_at" value="<?= !empty($s['scheduled_at']) ? e(date('Y-m-d\TH:i', strtotime($s['scheduled_at']))) : '' ?>">
    </div>
    <div class="sm:col-span-2">
      <label class="form-label" for="description">Description</label>
      <textarea class="form-textarea" id="description" name="description" rows="4"><?= e($s['description'] ?? '') ?></textarea>
    </div>
  </div>
  <div class="mt-8 flex flex-wrap gap-3 border-t border-slate-100 pt-6">
    <button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save changes</button>
    <a class="btn-ghost" href="<?= route('instructor/classroom') ?>">Cancel</a>
  </div>
</form>

<p class="mt-4 text-xs text-slate-400">Deleting a session also removes its participants, signals and chat messages. This cannot be undone.</p>
