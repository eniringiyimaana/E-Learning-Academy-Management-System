<?php
use App\Core\DB;
$u = user();
$unread = 0;
$notifications = 0;
try {
    $unread = (int) DB::scalar('SELECT COUNT(*) FROM messages WHERE receiver_id = ? AND is_read = 0', [$u['id'] ?? 0]);
    $notifications = (int) DB::scalar('SELECT COUNT(*) FROM notifications WHERE user_id = ? AND is_read = 0', [$u['id'] ?? 0]);
} catch (Throwable) {}
$role = auth()->role();
$messageRoute = str_contains((string) $role, 'admin') ? 'admin/messages' : (($role === 'parent') ? 'parent/dashboard' : $role . '/messages');
$profileRoute = in_array($role, ['admin', 'super_admin', 'parent'], true) ? dashboard_route() : $role . '/profile';
?>
<header class="sticky top-0 z-40 flex h-[72px] items-center justify-between gap-2 border-b border-slate-200 bg-white/95 px-4 backdrop-blur sm:gap-4 sm:px-6 lg:px-8">
  <div class="flex min-w-0 items-center gap-2 sm:gap-3">
    <button type="button" class="btn-ghost btn-sm shrink-0 lg:hidden" data-sidebar-open aria-label="Open menu"><?= icon('menu', 'h-5 w-5') ?></button>
    <div class="min-w-0">
      <h1 class="truncate text-base font-bold text-slate-900 sm:text-xl"><?= e($title ?? 'Dashboard') ?></h1>
      <p class="hidden text-xs text-slate-400 sm:block"><?= e(date('l, d F Y')) ?></p>
    </div>
  </div>

  <div class="flex shrink-0 items-center gap-1.5 sm:gap-3">
    <form method="get" action="<?= url('index.php') ?>" class="hidden md:block"><input type="hidden" name="r" value="search"><input class="form-input h-9 w-44" name="q" placeholder="Search…"></form>
    <a href="<?= route(dashboard_route()) ?>" class="hidden text-xs font-medium text-brand-700 hover:underline lg:inline">Overview</a>
    <a href="<?= route($messageRoute) ?>" class="relative grid h-9 w-9 place-items-center rounded-xl text-slate-500 hover:bg-slate-100" aria-label="Messages">
      <?= icon('message', 'h-5 w-5') ?>
      <?php if ($unread > 0): ?><span class="absolute -right-1 -top-1 grid h-4 min-w-4 place-items-center rounded-full bg-rose-500 px-1 text-[10px] font-bold text-white"><?= $unread ?></span><?php endif; ?>
    </a>
    <a href="<?= route('notifications') ?>" class="relative grid h-9 w-9 place-items-center rounded-xl text-slate-500 hover:bg-slate-100" aria-label="Notifications">
      <?= icon('bell', 'h-5 w-5') ?>
      <?php if ($notifications > 0): ?><span class="absolute -right-1 -top-1 grid h-4 min-w-4 place-items-center rounded-full bg-amber-500 px-1 text-[10px] font-bold text-white"><?= $notifications ?></span><?php endif; ?>
    </a>

    <div class="relative shrink-0" data-dropdown>
      <button type="button" class="flex items-center gap-2 rounded-xl border border-slate-200 py-1.5 pl-1.5 pr-2.5 hover:bg-slate-50" data-dropdown-trigger>
        <span class="grid h-8 w-8 place-items-center rounded-lg bg-brand-100 text-xs font-bold text-brand-700"><?= e(initials(($u['first_name'] ?? '') . ' ' . ($u['last_name'] ?? ''))) ?></span>
        <span class="hidden text-left leading-tight sm:block">
          <span class="block text-xs font-semibold text-slate-800"><?= e(($u['first_name'] ?? '') . ' ' . ($u['last_name'] ?? '')) ?></span>
          <span class="block text-[10px] capitalize text-slate-400"><?= e(str_replace('_', ' ', (string) $role)) ?></span>
        </span>
        <?= icon('chevron-down', 'h-4 w-4 text-slate-400') ?>
      </button>
      <div class="absolute right-0 mt-2 hidden w-56 overflow-hidden rounded-xl border border-slate-200 bg-white py-1 shadow-soft" data-dropdown-menu>
        <a class="flex items-center gap-2 px-4 py-2.5 text-sm hover:bg-slate-50" href="<?= route($profileRoute) ?>"><?= icon('user', 'h-4 w-4') ?> <?= e(t('nav.profile', 'My profile')) ?></a>
        <a class="flex items-center gap-2 px-4 py-2.5 text-sm hover:bg-slate-50" href="<?= route('notifications') ?>"><?= icon('bell', 'h-4 w-4') ?> <?= e(t('nav.notifications', 'Notifications')) ?></a>
        <a class="flex items-center gap-2 px-4 py-2.5 text-sm hover:bg-slate-50" href="<?= route('home') ?>"><?= icon('globe', 'h-4 w-4') ?> Website</a>
        <form method="post" action="<?= route('language-save') ?>" class="flex items-center gap-2 px-4 py-2.5 text-sm"><?= csrf_field() ?><select class="form-select h-8 flex-1" name="locale" onchange="this.form.submit()"><?php foreach (config('i18n.available', ['en' => 'English']) as $code => $label): ?><option value="<?= e($code) ?>" <?= current_locale() === $code ? 'selected' : '' ?>><?= e($label) ?></option><?php endforeach; ?></select></form>
        <div class="my-1 border-t border-slate-100"></div>
        <a class="flex items-center gap-2 px-4 py-2.5 text-sm text-rose-600 hover:bg-rose-50" href="<?= route('logout') ?>"><?= icon('logout', 'h-4 w-4') ?> <?= e(t('nav.signout', 'Sign out')) ?></a>
      </div>
    </div>
  </div>
</header>
