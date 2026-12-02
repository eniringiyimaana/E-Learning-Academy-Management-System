<?php /** @var array $assignment $courses */ $a = $assignment ?? []; ?>
<div class="mb-6"><a href="<?= route('instructor/assignments') ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Assignments</a><h2 class="mt-2 text-2xl font-bold"><?= $assignment ? 'Edit Assignment' : 'Create Assignment' ?></h2></div>
<form method="post" action="<?= route('instructor/assignment-save') ?>" class="card p-6 sm:p-8">
  <?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) ($a['id'] ?? 0) ?>">
  <div class="grid gap-5 sm:grid-cols-2">
    <div class="sm:col-span-2"><label class="form-label" for="title">Title *</label><input class="form-input" id="title" name="title" value="<?= e($a['title'] ?? '') ?>" required></div>
    <div><label class="form-label" for="course_id">Course</label><select class="form-select" id="course_id" name="course_id"><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>" <?= (int) ($a['course_id'] ?? 0) === (int) $course['id'] ? 'selected' : '' ?>><?= e($course['title']) ?></option><?php endforeach; ?></select></div>
    <div><label class="form-label" for="due_date">Due date</label><input class="form-input" type="datetime-local" id="due_date" name="due_date" value="<?= !empty($a['due_date']) ? date('Y-m-d\TH:i', strtotime($a['due_date'])) : '' ?>"></div>
    <div class="sm:col-span-2"><label class="form-label" for="description">Description</label><textarea class="form-textarea" id="description" name="description"><?= e($a['description'] ?? '') ?></textarea></div>
    <div class="sm:col-span-2"><label class="form-label" for="instructions">Instructions</label><textarea class="form-textarea" id="instructions" name="instructions"><?= e($a['instructions'] ?? '') ?></textarea></div>
    <div><label class="form-label" for="max_score">Maximum score</label><input class="form-input" type="number" step="0.01" id="max_score" name="max_score" value="<?= e($a['max_score'] ?? 100) ?>"></div>
    <div><label class="form-label" for="rubric_id">Grading rubric</label><select class="form-select" id="rubric_id" name="rubric_id"><option value="">No rubric</option><?php foreach (($rubrics ?? []) as $rubric): ?><option value="<?= (int) $rubric['id'] ?>" <?= (int) ($a['rubric_id'] ?? 0) === (int) $rubric['id'] ? 'selected' : '' ?>><?= e($rubric['title']) ?></option><?php endforeach; ?></select></div>
    <div><label class="form-label" for="allowed_extensions">Allowed extensions</label><input class="form-input" id="allowed_extensions" name="allowed_extensions" value="<?= e($a['allowed_extensions'] ?? 'pdf,doc,docx') ?>"></div>
    <div><label class="form-label" for="max_file_size">Max file size (bytes)</label><input class="form-input" type="number" id="max_file_size" name="max_file_size" value="<?= e($a['max_file_size'] ?? 15728640) ?>"></div>
    <div><label class="form-label" for="status">Status</label><select class="form-select" id="status" name="status"><?php foreach (['published', 'draft', 'closed'] as $status): ?><option value="<?= $status ?>" <?= ($a['status'] ?? 'published') === $status ? 'selected' : '' ?>><?= e(ucfirst($status)) ?></option><?php endforeach; ?></select></div>
    <div class="flex items-end"><label class="flex items-center gap-2 text-sm"><input type="checkbox" name="allow_late" value="1" <?= !empty($a['allow_late']) ? 'checked' : '' ?> class="h-4 w-4 accent-brand-600"> Allow late submissions</label></div>
  </div>
  <div class="mt-8 flex gap-3 border-t border-slate-100 pt-6"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save assignment</button><a class="btn-ghost" href="<?= route('instructor/assignments') ?>">Cancel</a></div>
</form>
