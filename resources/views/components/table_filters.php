<?php
/**
 * Reusable filter bar for server-side paginated tables.
 *
 * Expected $fields:
 *   ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => '…']
 *   ['name' => 'status', 'label' => 'Status', 'type' => 'select',
 *    'options' => ['active' => 'Active', 'pending' => 'Pending']]
 * Options may also be DB rows: [['id' => 1, 'title' => 'Course A'], …].
 */
$route = $route ?? current_route();
$hidden = $hidden ?? [];
$fields = $fields ?? [];
$hasFilter = false;
foreach ($fields as $field) {
    if (query_value((string) $field['name'], (string) ($field['default'] ?? '')) !== '') { $hasFilter = true; break; }
}
?>
<form method="get" action="<?= url('index.php') ?>" class="card mb-5 flex flex-wrap items-end gap-3 p-4">
  <input type="hidden" name="r" value="<?= e($route) ?>">
  <?php foreach ($hidden as $key => $value): ?>
    <input type="hidden" name="<?= e((string) $key) ?>" value="<?= e((string) $value) ?>">
  <?php endforeach; ?>

  <?php foreach ($fields as $field): ?>
    <?php
      $name = (string) $field['name'];
      $type = (string) ($field['type'] ?? 'text');
      $value = query_value($name, (string) ($field['default'] ?? ''));
      $width = (string) ($field['width'] ?? 'min-w-[190px] flex-1');
    ?>
    <label class="block <?= e($width) ?>">
      <span class="mb-1 block text-xs font-semibold text-slate-500"><?= e($field['label'] ?? $name) ?></span>
      <?php if ($type === 'select'): ?>
        <?php
          $options = $field['options'] ?? [];
          $pairs = [];
          if ($options && isset($options[0]) && is_array($options[0])) {
              $valueKey = (string) ($field['option_value'] ?? 'id');
              $labelKey = (string) ($field['option_label'] ?? 'title');
              foreach ($options as $option) {
                  $pairs[(string) ($option[$valueKey] ?? '')] = (string) ($option[$labelKey] ?? '');
              }
          } elseif ($options && array_is_list($options)) {
              foreach ($options as $option) { $pairs[(string) $option] = ucwords(str_replace('_', ' ', (string) $option)); }
          } else {
              $pairs = $options;
          }
        ?>
        <select class="form-select" name="<?= e($name) ?>">
          <option value=""><?= e($field['empty'] ?? 'All') ?></option>
          <?php foreach ($pairs as $key => $label): ?>
            <option value="<?= e((string) $key) ?>" <?= (string) $key === $value ? 'selected' : '' ?>><?= e((string) $label) ?></option>
          <?php endforeach; ?>
        </select>
      <?php else: ?>
        <input class="form-input" type="<?= e($type === 'date' ? 'date' : ($type === 'number' ? 'number' : 'text')) ?>" name="<?= e($name) ?>" value="<?= e($value) ?>" placeholder="<?= e($field['placeholder'] ?? 'Search…') ?>">
      <?php endif; ?>
    </label>
  <?php endforeach; ?>

  <button class="btn-outline" type="submit"><?= icon('search', 'h-4 w-4') ?> Apply</button>
  <?php if ($hasFilter): ?><a class="btn-ghost" href="<?= e(route($route, $hidden)) ?>">Reset</a><?php endif; ?>
</form>
