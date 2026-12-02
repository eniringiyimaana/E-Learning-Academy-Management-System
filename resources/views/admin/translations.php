<?php /** @var array $rows @var array $locales */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Translations</h2><p class="mt-1 text-sm text-slate-500">Manage interface strings used by navigation and new modules.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">Add translation</h3><form method="post" action="<?= route('admin/translation-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-3"><?= csrf_field() ?>
<select class="form-select" name="locale"><?php foreach ($locales as $code => $label): ?><option value="<?= e($code) ?>"><?= e($label) ?></option><?php endforeach; ?></select>
<input class="form-input" name="key" placeholder="Key (e.g. nav.dashboard)" required><input class="form-input" name="value" placeholder="Translated text" required><button class="btn-primary sm:col-span-3"><?= icon('plus', 'h-4 w-4') ?> Save translation</button></form></section>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Locale</th><th>Key</th><th>Text</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="3" class="p-10 text-center text-slate-500">No translations yet.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td><?= e($row['locale']) ?></td><td class="font-mono text-xs"><?= e($row['key']) ?></td><td><?= e($row['value']) ?></td></tr><?php endforeach; ?>
</tbody></table></div><div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'translations']); ?></div></section>
