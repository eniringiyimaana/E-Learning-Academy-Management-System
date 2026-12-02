<?php /** @var array $session $participants */ ?>
<div
  id="classroom-app"
  data-role="instructor"
  data-session-id="<?= (int) $sessionId ?>"
  data-user-id="<?= (int) $userId ?>"
  data-instructor-id="<?= (int) $instructorId ?>"
  data-csrf="<?= e($csrf) ?>"
  data-join-url="<?= e($joinUrl) ?>"
  data-poll-url="<?= e($pollUrl) ?>"
  data-send-url="<?= e($sendUrl) ?>"
  data-start-url="<?= e($startUrl) ?>"
  data-end-url="<?= e($endUrl) ?>"
  data-chat-url="<?= e($chatUrl) ?>"
>
  <div class="mb-6 flex flex-wrap items-start justify-between gap-4">
    <div>
      <a class="mb-2 inline-flex items-center gap-1 text-xs font-semibold text-brand-600 hover:underline" href="<?= route('instructor/classroom') ?>"><?= icon('arrow-left', 'h-4 w-4') ?> All live classes</a>
      <h2 class="text-2xl font-bold"><?= e($session['title']) ?></h2>
      <p class="mt-1 text-sm text-slate-500"><?= e($session['course_title']) ?> · <?= !empty($session['scheduled_at']) ? e(date_fmt($session['scheduled_at'])) : 'Unscheduled' ?></p>
    </div>
    <div class="text-right">
      <p id="classroom-status" class="chip bg-slate-100 text-slate-600">Not started</p>
      <p class="mt-2 text-xs text-slate-400">Session #<?= (int) $session['id'] ?></p>
    </div>
  </div>

  <?php if (!empty($session['description'])): ?>
    <div class="card mb-6 p-4 text-sm text-slate-600"><?= nl2br(e($session['description'])) ?></div>
  <?php endif; ?>

  <p id="classroom-error" class="mb-4 hidden rounded-xl border border-rose-200 bg-rose-50 p-3 text-sm text-rose-700"></p>

  <div class="grid gap-6 xl:grid-cols-[1fr_340px]">
    <div class="space-y-5">
      <section class="card overflow-hidden">
        <div class="flex flex-wrap items-center justify-between gap-3 border-b border-slate-100 px-4 py-3">
          <div>
            <h3 class="font-bold">Live meeting</h3>
            <p class="mt-0.5 text-xs text-slate-500">Use the microphone, camera and screen-share buttons inside the meeting.</p>
          </div>
          <a class="btn-outline btn-sm" href="<?= e($meetingUrl) ?>" target="_blank" rel="noopener">Open in new tab</a>
        </div>
        <iframe
          id="classroom-meeting"
          class="aspect-video w-full border-0 bg-slate-950"
          src="<?= e($meetingUrl) ?>"
          title="Live classroom meeting"
          allow="camera; microphone; fullscreen; display-capture; autoplay"
          allowfullscreen
        ></iframe>
      </section>

      <div class="card p-5">
        <h3 class="font-bold">Class controls</h3>
        <p class="mt-1 text-xs text-slate-500">These buttons update the class status in the Academy system. Video and audio are controlled inside the meeting frame. Students in enrolled courses see the same room.</p>
        <div class="mt-4 flex flex-wrap gap-3">
          <button type="button" class="btn-primary" data-classroom-start="meeting"><?= icon('play', 'h-4 w-4') ?> Mark class live</button>
          <button type="button" id="classroom-stop" class="btn-ghost text-rose-600 hover:bg-rose-50" <?= ($session['status'] ?? '') === 'live' ? '' : 'disabled' ?>><?= icon('x', 'h-4 w-4') ?> End class</button>
        </div>
        <p class="mt-4 rounded-xl bg-slate-50 px-3 py-2 text-xs text-slate-500">If your browser blocks the embedded frame, use <strong>Open in new tab</strong>. Meetings are hosted by Jitsi, not by the Academy website.</p>
      </div>
    </div>

    <aside class="space-y-5">
      <div class="card p-5">
        <h3 class="flex items-center gap-2 font-bold"><?= icon('users', 'h-4 w-4 text-brand-600') ?> In the room</h3>
        <div id="classroom-participants" class="mt-4 space-y-2">
          <?php if (!$participants): ?>
            <p class="text-xs text-slate-400">Waiting for students to join…</p>
          <?php else: ?>
            <?php foreach ($participants as $participant): ?>
              <div class="flex items-center justify-between rounded-xl bg-slate-50 px-3 py-2 text-xs">
                <span class="font-semibold"><?= e($participant['name']) ?></span>
                <span class="text-slate-400"><?= e(ucfirst($participant['role'])) ?></span>
              </div>
            <?php endforeach; ?>
          <?php endif; ?>
        </div>
      </div>

      <div class="card flex h-[26rem] flex-col overflow-hidden">
        <div class="flex items-center justify-between border-b border-slate-100 px-4 py-3">
          <h3 class="flex items-center gap-2 font-bold"><?= icon('message', 'h-4 w-4 text-brand-600') ?> Live chat</h3>
          <span id="chat-count" class="text-[11px] text-slate-400">0 messages</span>
        </div>
        <div id="chat-messages" class="flex-1 space-y-3 overflow-y-auto px-4 py-3" aria-live="polite">
          <p id="chat-empty" class="text-xs text-slate-400">No messages yet. Start the conversation.</p>
        </div>
        <p id="chat-error" class="hidden px-4 pb-2 text-[11px] text-rose-600"></p>
        <form id="chat-form" class="border-t border-slate-100 p-3">
          <div class="flex items-center gap-2">
            <input id="chat-input" class="form-input min-w-0 flex-1 !py-2" type="text" maxlength="1000" autocomplete="off" placeholder="Type a message…" aria-label="Chat message">
            <button id="chat-send" class="btn-primary btn-sm shrink-0" type="submit" aria-label="Send message"><?= icon('send', 'h-4 w-4') ?></button>
          </div>
        </form>
      </div>

      <div class="card p-5">
        <h3 class="font-bold">Meeting status</h3>
        <div id="classroom-peers" class="mt-3 text-xs text-slate-500"><p>Not started yet.</p></div>
        <p class="mt-4 text-[11px] leading-relaxed text-slate-400">The video room is independent of this page. Ending the class here does not remove messages from the chat.</p>
      </div>
    </aside>
  </div>
</div>
