<?php
/** @var array $thread $history */
$nameA = trim((string) ($thread['user_a_name'] ?? ''));
$nameB = trim((string) ($thread['user_b_name'] ?? ''));
?>
<div class="mb-7">
  <a href="<?= e(route('admin/messages')) ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> All messages</a>
  <h2 class="mt-2 text-2xl font-bold">Conversation</h2>
  <p class="mt-1 text-sm text-slate-500">Read-only oversight view. Administrators cannot send or reply.</p>
</div>

<div class="grid gap-6 xl:grid-cols-[1fr_280px]">
  <div>
    <?php foreach ($history as $message): ?>
      <article class="card mb-4 p-5">
        <div class="flex flex-wrap items-baseline justify-between gap-2">
          <p class="text-sm font-bold"><?= e($message['sender_name']) ?></p>
          <span class="text-xs text-slate-400"><?= e(date_fmt($message['created_at'], true)) ?></span>
        </div>
        <p class="mt-2 whitespace-pre-line text-sm leading-6 text-slate-700"><?= e($message['body']) ?></p>
        <?php if (!empty($message['attachment'])): ?>
          <a class="mt-3 inline-flex items-center gap-2 rounded-lg border border-brand-100 bg-brand-50 px-3 py-2 text-xs font-semibold text-brand-700 hover:bg-brand-100" href="<?= e(route('message/download&id=' . (int) $message['id'])) ?>">
            <?= icon('clip', 'h-4 w-4') ?> <?= e($message['attachment_name'] ?: 'Download attachment') ?>
            <?php if (!empty($message['attachment_size'])): ?><span class="font-normal text-brand-600/80">(<?= number_format((int) $message['attachment_size'] / 1024) ?> KB)</span><?php endif; ?>
          </a>
        <?php endif; ?>
        <p class="mt-3 text-[11px] <?= (int) $message['is_read'] ? 'text-teal-700' : 'text-slate-400' ?>">
          <?= (int) $message['is_read'] ? 'Read' : 'Unread' ?>
        </p>
      </article>
    <?php endforeach; ?>
  </div>
  <aside class="card h-fit p-5">
    <h3 class="font-bold">Thread details</h3>
    <dl class="mt-4 space-y-3 text-sm">
      <div><dt class="text-xs text-slate-400">Subject</dt><dd class="font-semibold"><?= e(App\Services\MessageThreads::displaySubject((string) $thread['subject'])) ?></dd></div>
      <div><dt class="text-xs text-slate-400">Participants</dt><dd class="font-semibold"><?= e($nameA) ?> · <?= e($nameB) ?></dd></div>
      <div><dt class="text-xs text-slate-400">Messages</dt><dd class="font-semibold"><?= count($history) ?></dd></div>
      <div><dt class="text-xs text-slate-400">Started</dt><dd class="font-semibold"><?= e(date_fmt($thread['created_at'], true)) ?></dd></div>
    </dl>
  </aside>
</div>
