<?php
/**
 * Shared pagination footer. Reads the array returned by TableQuery::paginate()
 * and preserves every active filter when building page links.
 */
$p = $pagination;
$param = (string) ($p['param'] ?? 'page');
$route = $route ?? current_route();
// Keep the other tables' page numbers on pages with several independent
// pagers (for example My Results), while replacing this pager's page number.
// Routing and CSRF keys are rebuilt by route().
$base = [];
foreach ($_GET as $key => $value) {
    if (!is_string($key) || $key === $param || $key === 'r' || $key === '_token' || $key === 'csrf_retry') { continue; }
    if (is_scalar($value)) { $base[$key] = (string) $value; }
}
$current = (int) ($p['page'] ?? 1);
$pages = max(1, (int) ($p['pages'] ?? 1));
$label = $label ?? 'records';
// Compact mode stacks the summary above a centred pager for narrow columns.
// Responsive sm: classes are viewport-based, so they do not help inside a
// fixed-width sidebar column.
$compact = (bool) ($compact ?? false);
$numberClass = $compact
    ? 'inline-flex h-8 w-7 items-center justify-center rounded-lg text-xs font-semibold'
    : 'inline-flex h-9 min-w-9 items-center justify-center rounded-lg px-2 text-xs font-semibold';
$arrowClass = $compact
    ? 'inline-flex h-8 w-7 items-center justify-center rounded-lg text-slate-600 hover:bg-slate-100'
    : 'btn-ghost btn-sm';

$pageLink = static function (int $number) use ($route, $base, $param): string {
    $query = $base;
    $query[$param] = $number;
    return route($route, $query);
};

$start = max(1, $current - 2);
$end = min($pages, $current + 2);
if ($end - $start < 4) {
    if ($current <= 3) { $end = min($pages, 5); } else { $start = max(1, $pages - 4); }
}
$items = [];
if ($start > 1) {
    $items[] = 1;
    if ($start > 2) { $items[] = null; }
}
for ($i = $start; $i <= $end; $i++) { $items[] = $i; }
if ($end < $pages) {
    if ($end < $pages - 1) { $items[] = null; }
    $items[] = $pages;
}
?>
<div class="<?= $compact ? 'mt-4 flex flex-col items-center gap-2' : 'mt-5 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between' ?>">
  <p class="<?= $compact ? 'text-center text-[11px] leading-4 text-slate-500' : 'text-xs text-slate-500' ?>">
    <?php if ((int) $p['total'] > 0): ?>
      Showing <span class="font-semibold text-slate-700"><?= (int) $p['from'] ?>–<?= (int) $p['to'] ?></span>
      of <span class="font-semibold text-slate-700"><?= (int) $p['total'] ?></span> <?= e($label) ?>
      · page <?= $current ?> of <?= $pages ?>
    <?php else: ?>
      No <?= e($label) ?> found
    <?php endif; ?>
  </p>
  <?php if ($pages > 1): ?>
    <nav class="flex flex-wrap items-center <?= $compact ? 'justify-center' : '' ?> gap-1" aria-label="Pagination">
      <?php if ($current > 1): ?>
        <a href="<?= e($pageLink($current - 1)) ?>" class="<?= $arrowClass ?>" aria-label="Previous page"><?= icon('chevron-down', 'h-4 w-4 rotate-90') ?></a>
      <?php else: ?>
        <span class="<?= $arrowClass ?> opacity-40" aria-disabled="true"><?= icon('chevron-down', 'h-4 w-4 rotate-90') ?></span>
      <?php endif; ?>

      <?php foreach ($items as $item): ?>
        <?php if ($item === null): ?>
          <span class="px-2 text-xs text-slate-400">…</span>
        <?php elseif ($item === $current): ?>
          <span class="<?= $numberClass ?> bg-brand-600 text-white" aria-current="page"><?= (int) $item ?></span>
        <?php else: ?>
          <a href="<?= e($pageLink((int) $item)) ?>" class="<?= $numberClass ?> text-slate-600 hover:bg-slate-100"><?= (int) $item ?></a>
        <?php endif; ?>
      <?php endforeach; ?>

      <?php if ($current < $pages): ?>
        <a href="<?= e($pageLink($current + 1)) ?>" class="<?= $arrowClass ?>" aria-label="Next page"><?= icon('chevron-down', 'h-4 w-4 -rotate-90') ?></a>
      <?php else: ?>
        <span class="<?= $arrowClass ?> opacity-40" aria-disabled="true"><?= icon('chevron-down', 'h-4 w-4 -rotate-90') ?></span>
      <?php endif; ?>
    </nav>
  <?php endif; ?>
</div>
