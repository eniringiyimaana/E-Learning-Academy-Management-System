<?php /** @var array $category @var array $topics */ ?>
<div class="mb-6"><a class="text-xs font-semibold text-brand-700 hover:underline" href="<?= route('forum') ?>">← All categories</a><h2 class="mt-2 text-2xl font-bold"><?= e($category['name']) ?></h2></div>
<section class="card mb-7 p-6">
  <h3 class="font-bold">Start a topic</h3>
  <form method="post" action="<?= route('forum/topic-save') ?>" class="mt-4 grid gap-4">
    <?= csrf_field() ?><input type="hidden" name="category_id" value="<?= (int) $category['id'] ?>">
    <input class="form-input" name="title" placeholder="Topic title" required>
    <textarea class="form-textarea" name="body" rows="4" placeholder="Ask your question…" required></textarea>
    <button class="btn-primary"><?= icon('send', 'h-4 w-4') ?> Post topic</button>
  </form>
</section>
<section class="card divide-y divide-slate-100">
  <?php if (!$topics): ?><p class="p-8 text-center text-sm text-slate-500">No topics in this category yet.</p><?php endif; ?>
  <?php foreach ($topics as $topic): ?>
  <a href="<?= route('forum/topic', ['id' => $topic['id']]) ?>" class="flex items-center gap-4 p-5 hover:bg-slate-50">
    <span class="grid h-9 w-9 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon($topic['is_pinned'] ? 'star' : 'message', 'h-5 w-5') ?></span>
    <span class="min-w-0 flex-1"><span class="block font-semibold"><?= e($topic['title']) ?></span><span class="text-xs text-slate-500">by <?= e($topic['author']) ?> · <?= time_ago($topic['last_post_at']) ?></span></span>
    <span class="chip"><?= (int) $topic['replies'] ?> replies</span>
    <?php if ($topic['is_locked']): ?><span class="chip">Locked</span><?php endif; ?>
  </a>
  <?php endforeach; ?>
</section>
