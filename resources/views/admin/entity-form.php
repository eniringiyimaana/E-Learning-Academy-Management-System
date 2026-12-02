<?php /** @var array $config $row */ $fields = $config['fields']; ?>
<div class="mb-6"><a href="<?= route('admin/entity&entity=' . $entity) ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Back to <?= e($config['label']) ?></a><h2 class="mt-2 text-2xl font-bold"><?= $row ? 'Edit' : 'Create' ?> <?= e(rtrim($config['label'], 's')) ?></h2></div>
<form method="post" enctype="multipart/form-data" class="card p-6 sm:p-8">
  <?= csrf_field() ?><input type="hidden" name="action" value="save"><input type="hidden" name="id" value="<?= (int) ($row['id'] ?? 0) ?>">
  <div class="grid gap-5 sm:grid-cols-2">
    <?php foreach ($fields as $field): ?>
      <?php
        $name     = (string) ($field[0] ?? '');
        $label    = (string) ($field[1] ?? '');
        $type     = (string) ($field[2] ?? 'text');
        $options  = is_array($field[3] ?? null) ? $field[3] : [];
        $required = (bool) ($field[4] ?? false);
      ?>
      <?php $value = $row[$name] ?? ''; ?>
      <?php if ($type === 'file'): ?>
        <div class="sm:col-span-2"><label class="form-label" for="field-<?= e($name) ?>"><?= e($label) ?></label><input class="form-input" type="file" id="field-<?= e($name) ?>" name="<?= e($name) ?>"><?php if (!empty($row[$config['fileColumn'] ?? $name])): ?><p class="mt-1 text-xs text-slate-500">Current: <?= e(basename($row[$config['fileColumn'] ?? $name])) ?></p><?php endif; ?></div>
      <?php elseif ($type === 'textarea'): ?>
        <div class="sm:col-span-2"><label class="form-label" for="field-<?= e($name) ?>"><?= e($label) ?><?= $required ? ' *' : '' ?></label><textarea class="form-textarea" id="field-<?= e($name) ?>" name="<?= e($name) ?>" <?= $required ? 'required' : '' ?>><?= e($value) ?></textarea></div>
      <?php elseif ($type === 'select'): ?>
        <div><label class="form-label" for="field-<?= e($name) ?>"><?= e($label) ?></label><select class="form-select" id="field-<?= e($name) ?>" name="<?= e($name) ?>" <?= $required ? 'required' : '' ?>><?php foreach ($options as [$optValue, $optLabel]): ?><option value="<?= e($optValue) ?>" <?= (string) $value === (string) $optValue ? 'selected' : '' ?>><?= e($optLabel) ?></option><?php endforeach; ?></select></div>
      <?php else: ?>
        <?php $inputType = $type === 'password' ? 'password' : ($type === 'number' ? 'number' : ($type === 'email' ? 'email' : ($type === 'datetime' ? 'datetime-local' : ($type === 'date' ? 'date' : 'text')))); ?>
        <?php if ($type === 'datetime' && $value): $value = date('Y-m-d\TH:i', strtotime($value)); endif; ?>
        <div><label class="form-label" for="field-<?= e($name) ?>"><?= e($label) ?><?= $required ? ' *' : '' ?></label><input class="form-input" type="<?= $inputType ?>" id="field-<?= e($name) ?>" name="<?= e($name) ?>" value="<?= $type === 'password' ? '' : e($value) ?>" <?= $type === 'number' ? 'step="any"' : '' ?> <?= $required && !$row ? 'required' : '' ?>></div>
      <?php endif; ?>
    <?php endforeach; ?>
  </div>
  <div class="mt-8 flex gap-3 border-t border-slate-100 pt-6"><button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save record</button><a class="btn-ghost" href="<?= route('admin/entity&entity=' . $entity) ?>">Cancel</a></div>
</form>
