<?php /** @var array $categories */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Community forum</h2><p class="mt-1 text-sm text-slate-500">Ask questions and share knowledge with the academy community.</p></div>
<div class="grid gap-5 sm:grid-cols-2">
  <?php if (!$categories): ?><p class="text-sm text-slate-500">No forum categories yet.</p><?php endif; ?>
  <?php foreach ($categories as $cat): ?>
  <a href="<?= route('forum/category', ['id' => $cat['id']]) ?>" class="card p-6 transition hover:border-brand-200">
    <div class="flex items-center justify-between"><h3 class="font-bold"><?= e($cat['name']) ?></h3><span class="chip"><?= (int) $cat['topics'] ?> topics</span></div>
    <p class="mt-2 text-sm text-slate-500"><?= e($cat['description']) ?></p>
    <p class="mt-4 text-xs text-slate-400">Last activity <?= time_ago($cat['last_post']) ?></p>
  </a>
  <?php endforeach; ?>
</div>
