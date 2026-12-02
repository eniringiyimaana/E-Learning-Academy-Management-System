<?php /** @var array $topic @var array $posts */ ?>
<div class="mb-6"><a class="text-xs font-semibold text-brand-700 hover:underline" href="<?= route('forum/category', ['id' => $topic['category_id'] ?? 0]) ?>">← <?= e($topic['category_name']) ?></a><h2 class="mt-2 text-2xl font-bold"><?= e($topic['title']) ?></h2><p class="text-xs text-slate-500">Started by <?= e($topic['author']) ?> · <?= date_fmt($topic['created_at'], true) ?></p></div>
<section class="card mb-7 divide-y divide-slate-100">
  <article class="p-6"><p class="whitespace-pre-line text-sm leading-7 text-slate-700"><?= e($topic['body']) ?></p></article>
  <?php foreach ($posts as $post): ?>
    <article class="flex gap-4 p-6"><span class="grid h-9 w-9 shrink-0 place-items-center rounded-xl bg-slate-100 text-xs font-bold text-slate-600"><?= initials($post['author']) ?></span><div><p class="text-xs font-semibold text-slate-800"><?= e($post['author']) ?> <span class="font-normal text-slate-400">· <?= time_ago($post['created_at']) ?></span></p><p class="mt-2 whitespace-pre-line text-sm leading-7 text-slate-700"><?= e($post['body']) ?></p></div></article>
  <?php endforeach; ?>
</section>
<?php if (!$topic['is_locked']): ?>
<section class="card p-6">
  <h3 class="font-bold">Reply</h3>
  <form method="post" action="<?= route('forum/post-save', ['id' => $topic['id']]) ?>" class="mt-4 grid gap-4"><?= csrf_field() ?><textarea class="form-textarea" name="body" rows="4" placeholder="Write a reply…" required></textarea><button class="btn-primary"><?= icon('send', 'h-4 w-4') ?> Post reply</button></form>
</section>
<?php else: ?><p class="text-sm text-slate-500">This topic is locked.</p><?php endif; ?>
