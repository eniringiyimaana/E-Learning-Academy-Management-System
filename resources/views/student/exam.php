<?php /** @var array $exam $attempt $questions $course */ ?>
<div class="mb-6 flex flex-wrap items-center justify-between gap-4">
  <div>
    <a href="<?= route('student/exams') ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Examinations</a>
    <h2 class="mt-2 text-2xl font-bold"><?= e($exam['title']) ?></h2>
    <p class="mt-1 text-sm text-slate-500"><?= e($course['title']) ?> · Attempt <?= (int) $attempt['attempt_number'] ?> of <?= (int) $exam['max_attempts'] ?></p>
  </div>
  <div class="card px-5 py-3 text-center">
    <p class="text-[10px] uppercase tracking-widest text-slate-400">Time remaining</p>
    <p class="font-mono text-2xl font-bold text-slate-900" data-countdown="<?= (int) $secondsLeft ?>" data-countdown-form="exam-form">--:--</p>
  </div>
</div>

<div class="alert alert-info mb-6"><?= icon('info', 'mt-0.5 h-5 w-5 shrink-0') ?><span><?= e($exam['instructions'] ?: 'Answer all questions. The exam submits automatically when time expires.') ?></span></div>

<form method="post" action="<?= route('student/submit-exam') ?>" id="exam-form" class="space-y-5">
  <?= csrf_field() ?>
  <input type="hidden" name="attempt_id" value="<?= (int) $attempt['id'] ?>">
  <?php foreach ($questions as $index => $question): ?>
    <section class="card p-6">
      <div class="flex items-start gap-3">
        <span class="grid h-8 w-8 shrink-0 place-items-center rounded-lg bg-brand-100 text-xs font-bold text-brand-700"><?= $index + 1 ?></span>
        <div class="min-w-0 flex-1">
          <p class="font-semibold text-slate-900"><?= e($question['question']) ?></p>
          <p class="mt-1 text-[11px] uppercase tracking-wider text-slate-400"><?= e(str_replace('_', ' ', $question['type'])) ?> · <?= e($question['points']) ?> mark(s)</p>

          <?php if ($question['type'] === 'essay'): ?>
            <textarea class="form-textarea mt-4" name="answer[<?= (int) $question['id'] ?>]" rows="5" placeholder="Write your answer here…"></textarea>
            <p class="mt-1 text-xs text-slate-400"><span data-char-count="answer-<?= (int) $question['id'] ?>">0</span> characters</p>
          <?php elseif ($question['type'] === 'short_answer' || $question['type'] === 'matching' || !$question['option_list']): ?>
            <input class="form-input mt-4" type="text" name="answer[<?= (int) $question['id'] ?>]" placeholder="<?= $question['type'] === 'matching' ? 'Enter the matching pair, e.g. Section 4=academic monologue' : 'Type your answer' ?>">
          <?php else: ?>
            <div class="mt-4 space-y-2">
              <?php foreach ($question['option_list'] as $option): ?>
                <label class="flex cursor-pointer items-center gap-3 rounded-xl border border-slate-200 p-3 text-sm transition hover:border-brand-400 hover:bg-brand-50/50">
                  <input type="radio" name="answer[<?= (int) $question['id'] ?>]" value="<?= e($option) ?>" class="h-4 w-4 accent-brand-600">
                  <span><?= e($option) ?></span>
                </label>
              <?php endforeach; ?>
            </div>
          <?php endif; ?>
        </div>
      </div>
    </section>
  <?php endforeach; ?>
  <div class="card flex flex-wrap items-center justify-between gap-3 p-6">
    <p class="text-xs text-slate-500">Once submitted, this attempt cannot be edited. Objective questions are graded automatically.</p>
    <button class="btn-primary" type="submit"><?= icon('check-circle', 'h-4 w-4') ?> Submit examination</button>
  </div>
</form>
<p class="hidden" id="answer-<?= (int) ($questions[0]['id'] ?? 0) ?>"></p>
<script>
(function () {
  var endpoint = <?= json_encode(route('student/proctor-event')) ?>;
  var attemptId = <?= (int) ($attempt['id'] ?? 0) ?>;
  var token = <?= json_encode(csrf_token()) ?>;
  function record(type, detail) {
    var body = new FormData();
    body.append('_token', token);
    body.append('attempt_id', attemptId);
    body.append('event_type', type);
    body.append('detail', detail || '');
    fetch(endpoint, { method: 'POST', body: body, keepalive: true }).catch(function () {});
  }
  document.addEventListener('visibilitychange', function () { if (document.hidden) { record('tab_blur', 'Tab or window lost focus'); } });
  document.addEventListener('copy', function () { record('copy', 'Copy used during examination'); });
  document.addEventListener('paste', function () { record('paste', 'Paste used during examination'); });
  document.addEventListener('fullscreenchange', function () { if (!document.fullscreenElement && document.documentElement.requestFullscreen) { record('fullscreen_exit', 'Left fullscreen'); } });
  window.addEventListener('beforeunload', function () { record('disconnect', 'Page closed before submission'); });
})();
</script>
