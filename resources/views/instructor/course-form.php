<?php /** @var array $course $categories */ $errors = errors(); $c = $course ?? []; ?>
<div class="mb-6"><a href="<?= route('instructor/courses') ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> My courses</a><h2 class="mt-2 text-2xl font-bold"><?= $course ? 'Edit Course' : 'Create Course' ?></h2></div>
<form method="post" action="<?= route('instructor/course-save') ?>" enctype="multipart/form-data" class="card p-6 sm:p-8">
  <?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) ($c['id'] ?? 0) ?>">
  <div class="grid gap-5 sm:grid-cols-2">
    <div class="sm:col-span-2"><label class="form-label" for="title">Course title *</label><input class="form-input" id="title" name="title" value="<?= e($c['title'] ?? '') ?>" required></div>
    <div><label class="form-label" for="code">Course code *</label><input class="form-input" id="code" name="code" value="<?= e($c['code'] ?? '') ?>" required></div>
    <div><label class="form-label" for="category_id">Category *</label><select class="form-select" id="category_id" name="category_id" required><?php foreach ($categories as $cat): ?><option value="<?= (int) $cat['id'] ?>" <?= (int) ($c['category_id'] ?? 0) === (int) $cat['id'] ? 'selected' : '' ?>><?= e($cat['name']) ?></option><?php endforeach; ?></select></div>
    <div class="sm:col-span-2"><label class="form-label" for="subtitle">Subtitle</label><input class="form-input" id="subtitle" name="subtitle" value="<?= e($c['subtitle'] ?? '') ?>"></div>
    <div class="sm:col-span-2"><label class="form-label" for="description">Description</label><textarea class="form-textarea" id="description" name="description"><?= e($c['description'] ?? '') ?></textarea></div>
    <div class="sm:col-span-2"><label class="form-label" for="objectives">Learning objectives <span class="text-xs font-normal text-slate-400">(one per line)</span></label><textarea class="form-textarea" id="objectives" name="objectives"><?= e($c['objectives'] ?? '') ?></textarea></div>
    <div class="sm:col-span-2"><label class="form-label" for="requirements">Requirements</label><textarea class="form-textarea" id="requirements" name="requirements"><?= e($c['requirements'] ?? '') ?></textarea></div>
    <div><label class="form-label" for="duration_hours">Duration (hours) *</label><input class="form-input" type="number" id="duration_hours" name="duration_hours" value="<?= e($c['duration_hours'] ?? 0) ?>" required></div>
    <div><label class="form-label" for="price">Price (UGX) *</label><input class="form-input" type="number" step="0.01" id="price" name="price" value="<?= e($c['price'] ?? 0) ?>" required></div>
    <div><label class="form-label" for="old_price">Old price (optional)</label><input class="form-input" type="number" step="0.01" id="old_price" name="old_price" value="<?= e($c['old_price'] ?? '') ?>"></div>
    <div><label class="form-label" for="level">Level</label><select class="form-select" id="level" name="level"><?php foreach (['beginner', 'intermediate', 'advanced', 'all_levels'] as $level): ?><option value="<?= $level ?>" <?= ($c['level'] ?? 'all_levels') === $level ? 'selected' : '' ?>><?= e(ucwords(str_replace('_', ' ', $level))) ?></option><?php endforeach; ?></select></div>
    <div><label class="form-label" for="language">Language</label><input class="form-input" id="language" name="language" value="<?= e($c['language'] ?? 'English') ?>"></div>
    <div><label class="form-label" for="max_students">Enrollment limit</label><input class="form-input" type="number" id="max_students" name="max_students" value="<?= e($c['max_students'] ?? '') ?>"></div>
    <div><label class="form-label" for="completion_rule">Completion rule (%)</label><input class="form-input" type="number" min="1" max="100" id="completion_rule" name="completion_rule" value="<?= e($c['completion_rule'] ?? 80) ?>"></div>
    <div><label class="form-label" for="status">Status</label><select class="form-select" id="status" name="status"><?php foreach (['draft', 'published', 'archived'] as $status): ?><option value="<?= $status ?>" <?= ($c['status'] ?? 'draft') === $status ? 'selected' : '' ?>><?= e(ucfirst($status)) ?></option><?php endforeach; ?></select></div>
    <div><label class="form-label" for="thumbnail">Thumbnail</label><input class="form-input" type="file" id="thumbnail" name="thumbnail" accept=".jpg,.jpeg,.png,.webp"></div>
    <div class="flex items-end"><label class="flex items-center gap-2 text-sm"><input type="checkbox" name="featured" value="1" <?= !empty($c['featured']) ? 'checked' : '' ?> class="h-4 w-4 accent-brand-600"> Feature this course</label></div>
  </div>
  <div class="mt-8 flex gap-3 border-t border-slate-100 pt-6"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save course</button><a class="btn-ghost" href="<?= route('instructor/courses') ?>">Cancel</a></div>
</form>
