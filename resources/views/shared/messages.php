<?php
/**
 * Shared three-pane message centre for students and instructors.
 *
 * Expected variables:
 *   $routeName      route used for conversation links and form POSTs
 *   $subtitle       heading subtitle
 *   $pagination     conversation pager
 *   $conversations  rows from MessageThreads::conversations()
 *   $thread         active thread row or null
 *   $history        messages of the active thread
 *   $otherName      display name of the other participant
 *   $recipients     compose recipient options: [[id, name], …]
 *   $recipientLabel label for the compose recipient field
 *   $viewerId       current user id
 */
$selectedId = $thread ? (int) $thread['id'] : 0;
$threadLink = static fn (int $id): string => route($routeName . '&thread=' . $id);
$fileAccept = '.pdf,.doc,.docx,.ppt,.pptx,.txt,.csv,.xlsx,.jpg,.jpeg,.png,.webp,.gif,.mp3,.mp4,.zip';
?>
<div class="mb-7">
  <h2 class="text-2xl font-bold">Messages</h2>
  <p class="mt-1 text-sm text-slate-500"><?= e($subtitle) ?></p>
</div>

<div class="grid items-start gap-6 xl:grid-cols-[280px_minmax(0,1fr)_300px]">
  <section class="card overflow-hidden">
    <div class="border-b border-slate-100 px-4 py-3">
      <p class="text-xs font-semibold uppercase tracking-wide text-slate-400">Conversations</p>
    </div>
    <div class="divide-y divide-slate-100">
      <?php if (!$conversations): ?>
        <p class="p-6 text-center text-sm text-slate-500">No conversations yet.</p>
      <?php endif; ?>
      <?php foreach ($conversations as $conversation): ?>
        <?php
          $isA = (int) $conversation['user_a_id'] === (int) $viewerId;
          $conversationName = $isA ? $conversation['user_b_name'] : $conversation['user_a_name'];
          $unread = (int) $conversation['unread'];
        ?>
        <?php // A full-card overlay link keeps the attachment link a sibling instead of nesting <a> in <a>. ?>
        <div class="relative p-4 transition <?= $selectedId === (int) $conversation['id'] ? 'bg-brand-50' : 'hover:bg-slate-50' ?>">
          <a class="absolute inset-0" href="<?= e($threadLink((int) $conversation['id'])) ?>" aria-label="Open conversation with <?= e($conversationName) ?>"></a>
          <div class="pointer-events-none">
            <div class="flex items-start justify-between gap-2">
              <p class="truncate text-sm font-bold <?= $unread > 0 ? 'text-brand-700' : 'text-slate-800' ?>"><?= e($conversationName) ?></p>
              <span class="shrink-0 text-[11px] text-slate-400"><?= e(time_ago($conversation['last_at'])) ?></span>
            </div>
            <p class="mt-1 truncate text-xs font-semibold text-slate-600"><?= e(App\Services\MessageThreads::displaySubject((string) $conversation['subject'])) ?></p>
            <p class="mt-1 line-clamp-2 text-xs text-slate-500"><?= e($conversation['last_body']) ?></p>
            <div class="mt-2 flex min-h-5 items-center justify-between gap-2">
              <?php if ($unread > 0): ?>
                <span class="chip bg-brand-600 text-white"><?= $unread ?> new</span>
              <?php else: ?>
                <span></span>
              <?php endif; ?>
              <?php if (!empty($conversation['last_attachment_name'])): ?>
                <a class="pointer-events-auto relative z-10 inline-flex min-w-0 max-w-full items-center gap-1 text-[11px] font-semibold text-brand-700 hover:underline" href="<?= e(route('message/download&id=' . (int) $conversation['last_id'])) ?>">
                  <?= icon('clip', 'h-3 w-3 shrink-0') ?> <span class="min-w-0 truncate"><?= e($conversation['last_attachment_name']) ?></span>
                </a>
              <?php endif; ?>
            </div>
          </div>
        </div>
      <?php endforeach; ?>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'conversations', 'compact' => true]); ?>
  </section>

  <section class="card overflow-hidden">
    <?php if ($thread): ?>
      <div class="flex items-center justify-between gap-3 border-b border-slate-100 px-5 py-4">
        <div class="min-w-0">
          <h3 class="truncate text-base font-bold"><?= e(App\Services\MessageThreads::displaySubject((string) $thread['subject'])) ?></h3>
          <p class="mt-0.5 text-xs text-slate-500">With <?= e($otherName) ?></p>
        </div>
        <a href="<?= e(route($routeName)) ?>" class="btn-ghost btn-sm">Close</a>
      </div>
      <div class="max-h-[640px] space-y-4 overflow-y-auto p-5">
        <?php foreach ($history as $message): ?>
          <?php $mine = (int) $message['sender_id'] === (int) $viewerId; ?>
          <article class="rounded-xl border p-4 <?= $mine ? 'ml-8 border-brand-100 bg-brand-50/60' : 'mr-8 border-slate-100 bg-white' ?>">
            <div class="flex flex-wrap items-baseline justify-between gap-2">
              <p class="text-sm font-bold"><?= $mine ? 'You' : e($message['sender_name']) ?></p>
              <span class="text-[11px] text-slate-400"><?= e(time_ago($message['created_at'])) ?></span>
            </div>
            <p class="mt-2 whitespace-pre-line text-sm leading-6 text-slate-700"><?= e($message['body']) ?></p>
            <?php if (!empty($message['attachment'])): ?>
              <a class="mt-3 inline-flex items-center gap-2 rounded-lg border border-brand-100 bg-white px-3 py-2 text-xs font-semibold text-brand-700 hover:bg-brand-100" href="<?= e(route('message/download&id=' . (int) $message['id'])) ?>">
                <?= icon('clip', 'h-4 w-4') ?> <?= e($message['attachment_name'] ?: 'Download attachment') ?>
                <?php if (!empty($message['attachment_size'])): ?><span class="font-normal text-brand-600/80">(<?= number_format((int) $message['attachment_size'] / 1024) ?> KB)</span><?php endif; ?>
              </a>
            <?php endif; ?>
            <div class="mt-3 flex items-center justify-between gap-2 border-t border-slate-100 pt-2">
              <?php if ($mine): ?>
                <span class="text-[11px] <?= (int) $message['is_read'] ? 'text-teal-700' : 'text-slate-400' ?>"><?= (int) $message['is_read'] ? 'Read' : 'Delivered' ?></span>
              <?php else: ?>
                <span></span>
              <?php endif; ?>
              <button type="button" class="quote-button inline-flex items-center gap-1 text-[11px] font-semibold text-brand-700 hover:underline"
                      data-quote="<?= e((string) $message['body']) ?>"><?= icon('quote', 'h-3 w-3') ?> Quote</button>
            </div>
          </article>
        <?php endforeach; ?>
      </div>
    <?php else: ?>
      <div class="grid h-full min-h-[340px] place-items-center p-10 text-center">
        <div>
          <span class="mx-auto grid h-14 w-14 place-items-center rounded-2xl bg-brand-50 text-brand-600"><?= icon('message', 'h-6 w-6') ?></span>
          <p class="mt-4 text-sm font-semibold text-slate-700">Select a conversation</p>
          <p class="mt-1 text-xs text-slate-500">Choose a thread on the left, or start a new message.</p>
        </div>
      </div>
    <?php endif; ?>
  </section>

  <aside class="card h-fit p-5">
    <?php if ($thread): ?>
      <h3 class="font-bold">Reply to <?= e($otherName) ?></h3>
      <form method="post" enctype="multipart/form-data" class="mt-4 space-y-4" data-message-form>
        <?= csrf_field() ?>
        <input type="hidden" name="thread_id" value="<?= (int) $thread['id'] ?>">
        <div>
          <label class="form-label" for="reply-body">Reply</label>
          <textarea class="form-textarea" id="reply-body" name="body" rows="7" placeholder="Write your reply…" required></textarea>
        </div>
        <div>
          <label class="form-label" for="reply-attachment">Attachment (optional)</label>
          <input class="form-input" type="file" id="reply-attachment" name="attachment" accept="<?= e($fileAccept) ?>">
          <p class="mt-1 text-[11px] text-slate-500">Documents, images, audio, video or ZIP. Up to 15 MB.</p>
        </div>
        <button class="btn-primary btn-block" type="submit"><?= icon('send', 'h-4 w-4') ?> Send reply</button>
      </form>
      <a href="<?= e(route($routeName)) ?>" class="btn-ghost btn-block mt-3">New message</a>
      <script>
        (function () {
          var box = document.querySelector('[data-message-form] textarea[name="body"]');
          document.querySelectorAll('.quote-button').forEach(function (button) {
            button.addEventListener('click', function () {
              if (!box) { return; }
              var quoted = (button.getAttribute('data-quote') || '').split('\n').map(function (line) {
                return '> ' + line;
              }).join('\n');
              box.value = (box.value ? box.value + '\n\n' : '') + quoted + '\n\n';
              box.focus();
              box.scrollIntoView({ behavior: 'smooth', block: 'center' });
            });
          });
        })();
      </script>
    <?php else: ?>
      <h3 class="font-bold">New message</h3>
      <form method="post" enctype="multipart/form-data" class="mt-4 space-y-4">
        <?= csrf_field() ?>
        <div>
          <label class="form-label" for="receiver_id"><?= e($recipientLabel) ?></label>
          <select class="form-select" id="receiver_id" name="receiver_id" required>
            <?php foreach ($recipients as $recipient): ?>
              <option value="<?= (int) $recipient['id'] ?>"><?= e($recipient['name']) ?></option>
            <?php endforeach; ?>
          </select>
        </div>
        <div>
          <label class="form-label" for="subject">Subject</label>
          <input class="form-input" id="subject" name="subject" required>
        </div>
        <div>
          <label class="form-label" for="body">Message</label>
          <textarea class="form-textarea" id="body" name="body" rows="6" required></textarea>
        </div>
        <div>
          <label class="form-label" for="attachment">Attachment (optional)</label>
          <input class="form-input" type="file" id="attachment" name="attachment" accept="<?= e($fileAccept) ?>">
          <p class="mt-1 text-[11px] text-slate-500">Documents, images, audio, video or ZIP. Up to 15 MB.</p>
        </div>
        <button class="btn-primary btn-block" type="submit"><?= icon('send', 'h-4 w-4') ?> Send message</button>
      </form>
    <?php endif; ?>
  </aside>
</div>
