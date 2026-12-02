<?php /** @var array $exam $courses */ $x = $exam ?? []; ?>
<div class="mb-6"><a href="<?= route('instructor/exams') ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Examinations</a><h2 class="mt-2 text-2xl font-bold"><?= $exam ? 'Edit Examination' : 'Create Examination' ?></h2></div>
<form method="post" action="<?= route('instructor/exam-save') ?>" class="card p-6 sm:p-8">
  <?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) ($x['id'] ?? 0) ?>">
  <div class="grid gap-5 sm:grid-cols-2">
    <div class="sm:col-span-2"><label class="form-label" for="title">Title *</label><input class="form-input" id="title" name="title" value="<?= e($x['title'] ?? '') ?>" required></div>
    <div><label class="form-label" for="course_id">Course</label><select class="form-select" id="course_id" name="course_id"><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>" <?= (int) ($x['course_id'] ?? 0) === (int) $course['id'] ? 'selected' : '' ?>><?= e($course['title']) ?></option><?php endforeach; ?></select></div>
    <div><label class="form-label" for="duration_minutes">Duration (minutes)</label><input class="form-input" type="number" id="duration_minutes" name="duration_minutes" value="<?= e($x['duration_minutes'] ?? 60) ?>"></div>
    <div class="sm:col-span-2"><label class="form-label" for="description">Description</label><textarea class="form-textarea" id="description" name="description"><?= e($x['description'] ?? '') ?></textarea></div>
    <div class="sm:col-span-2"><label class="form-label" for="instructions">Instructions shown to students</label><textarea class="form-textarea" id="instructions" name="instructions"><?= e($x['instructions'] ?? '') ?></textarea></div>
    <div><label class="form-label" for="pass_score">Pass score</label><input class="form-input" type="number" step="0.01" id="pass_score" name="pass_score" value="<?= e($x['pass_score'] ?? 50) ?>"></div>
    <div><label class="form-label" for="max_score">Maximum score</label><input class="form-input" type="number" step="0.01" id="max_score" name="max_score" value="<?= e($x['max_score'] ?? 100) ?>"></div>
    <div><label class="form-label" for="max_attempts">Maximum attempts</label><input class="form-input" type="number" id="max_attempts" name="max_attempts" value="<?= e($x['max_attempts'] ?? 1) ?>"></div>
    <div><label class="form-label" for="status">Status</label><select class="form-select" id="status" name="status"><?php foreach (['published', 'draft', 'closed'] as $status): ?><option value="<?= $status ?>" <?= ($x['status'] ?? 'published') === $status ? 'selected' : '' ?>><?= e(ucfirst($status)) ?></option><?php endforeach; ?></select></div>
    <div class="sm:col-span-2 grid gap-3 sm:grid-cols-2">
      <?php foreach ([
        ['randomize_questions', 'Randomise question order'], ['randomize_options', 'Randomise answer options'],
        ['prevent_duplicate', 'Prevent duplicate submissions'], ['auto_submit', 'Auto-submit when time expires'],
      ] as [$field, $label]): ?>
        <label class="flex items-center gap-2 text-sm"><input type="checkbox" name="<?= $field ?>" value="1" <?= !empty($x[$field]) ? 'checked' : '' ?> class="h-4 w-4 accent-brand-600"> <?= e($label) ?></label>
      <?php endforeach; ?>
    </div>
  </div>
  <div class="mt-8 flex gap-3 border-t border-slate-100 pt-6"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save examination</button><a class="btn-ghost" href="<?= route('instructor/exams') ?>">Cancel</a></div>
</form>
