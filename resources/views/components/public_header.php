<?php
$app = config('app');
$links = [
  'home'        => 'Home',
  'about'       => 'About YCBN',
  'programmes'  => 'The Academy',
  'courses'     => 'Learning Areas',
  'instructors' => 'Facilitators',
  'news'        => 'News',
  'faq'         => 'FAQ',
  'contact'     => 'Contact',
];
?>
<header class="sticky top-0 z-50 border-b border-slate-200/80 bg-white/95 backdrop-blur">
  <div class="container-academy flex h-[72px] items-center justify-between gap-4">
    <a href="<?= route('home') ?>" class="flex shrink-0 items-center gap-2.5">
      <img class="h-11 w-11 shrink-0 object-contain" src="<?= asset('images/logo.png') ?>" alt="YCBN logo">
      <span class="min-w-0 leading-tight">
        <span class="block text-lg font-bold tracking-tight text-slate-900">YCBN</span>
        <span class="hidden text-[10px] font-semibold uppercase tracking-[0.13em] text-brand-600 sm:block">Career &amp; Leadership Academy</span>
      </span>
    </a>

    <nav class="hidden items-center gap-1 xl:flex" aria-label="Main navigation">
      <?php foreach ($links as $key => $label): ?>
        <a href="<?= route($key) ?>" class="nav-link <?= ($active ?? '') === $key ? 'nav-link-active' : '' ?>"><?= e($label) ?></a>
      <?php endforeach; ?>
    </nav>

  <div class="flex items-center gap-2">
    <form method="get" action="<?= url('index.php') ?>" class="hidden 2xl:block"><input type="hidden" name="r" value="search"><input class="form-input h-9 w-36" name="q" placeholder="Search…"></form>
    <?php if (auth()->check()): ?>
        <a href="<?= route(dashboard_route()) ?>" class="btn-primary btn-sm hidden sm:inline-flex">
          <?= icon('grid', 'h-4 w-4') ?> My Portal
        </a>
      <?php else: ?>
        <a href="<?= route('login') ?>" class="nav-link hidden sm:inline-flex">Log in</a>
        <a href="<?= route('register') ?>" class="btn-primary btn-sm hidden sm:inline-flex"><?= icon('user', 'h-4 w-4') ?> Register Now</a>
      <?php endif; ?>
      <button type="button" class="btn-ghost btn-sm xl:hidden" data-menu-toggle aria-label="Toggle menu"><?= icon('menu', 'h-5 w-5') ?></button>
    </div>
  </div>

  <nav id="mobile-menu" class="hidden border-t border-slate-200 bg-white px-4 py-3 xl:hidden" aria-label="Mobile navigation">
    <div class="grid gap-1">
      <?php if (!auth()->check()): ?>
        <a href="<?= route('register') ?>" class="btn-primary btn-block btn-sm mb-2 sm:hidden"><?= icon('user', 'h-4 w-4') ?> Register Now</a>
      <?php endif; ?>
      <?php foreach ($links as $key => $label): ?>
        <a href="<?= route($key) ?>" class="nav-link"><?= e($label) ?></a>
      <?php endforeach; ?>
      <?php if (!auth()->check()): ?>
        <a href="<?= route('login') ?>" class="nav-link">Log in</a>
      <?php endif; ?>
    </div>
  </nav>
</header>
