<?php /** @var array $assignment $submission */ ?>
<div class="mb-6">
  <a href="<?= route('student/assignments') ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> All assignments</a>
  <h2 class="mt-2 text-2xl font-bold"><?= e($assignment['title']) ?></h2>
  <p class="mt-1 text-sm text-slate-500"><?= e($assignment['course_title']) ?> · Due <?= e(date_fmt($assignment['due_date'], true)) ?> · Maximum <?= e($assignment['max_score']) ?> marks</p>
</div>

<div class="grid gap-6 xl:grid-cols-[1fr_340px]">
  <div class="space-y-6">
    <section class="card p-6">
      <h3 class="font-bold">Description</h3>
      <p class="mt-3 whitespace-pre-line text-sm leading-7 text-slate-600"><?= e($assignment['description']) ?></p>
      <h3 class="mt-6 font-bold">Instructions</h3>
      <p class="mt-3 whitespace-pre-line text-sm leading-7 text-slate-600"><?= e($assignment['instructions']) ?></p>
      <div class="mt-6 flex flex-wrap gap-3 text-xs">
        <span class="chip">Accepted: <?= e(strtoupper(str_replace(',', ', ', $assignment['allowed_extensions']))) ?></span>
        <span class="chip">Max size: <?= round((int) $assignment['max_file_size'] / 1048576, 1) ?> MB</span>
        <span class="chip">Late submissions: <?= $assignment['allow_late'] ? 'allowed' : 'not allowed' ?></span>
      </div>
    </section>

    <?php if (!$submission || $submission['status'] !== 'graded'): ?>
      <section class="card p-6">
        <h3 class="font-bold"><?= $submission ? 'Update your submission' : 'Submit your work' ?></h3>
        <form method="post" action="<?= route('student/submit-assignment') ?>" enctype="multipart/form-data" class="mt-5 space-y-5">
          <?= csrf_field() ?>
          <input type="hidden" name="id" value="<?= (int) $assignment['id'] ?>">
          <div>
            <label class="form-label" for="submission">Upload file</label>
            <input class="form-input" type="file" id="submission" name="submission" accept="<?= e(str_replace(',', ',.', $assignment['allowed_extensions'])) ?>" required>
            <?php if ($submission): ?><p class="mt-1 text-xs text-slate-500">Current file: <a class="text-brand-700" href="<?= e(upload_url($submission['file_path'])) ?>" target="_blank">Download</a></p><?php endif; ?>
          </div>
          <div>
            <label class="form-label" for="comment">Message to instructor (optional)</label>
            <textarea class="form-textarea" id="comment" name="comment"><?= e($submission['comment'] ?? '') ?></textarea>
          </div>
          <button class="btn-primary" type="submit"><?= icon('upload', 'h-4 w-4') ?> <?= $submission ? 'Resubmit assignment' : 'Submit assignment' ?></button>
        </form>
      </section>
    <?php endif; ?>
  </div>

  <aside class="space-y-5">
    <div class="card p-6">
      <h3 class="font-bold">Submission Status</h3>
      <?php if (!$submission): ?>
        <p class="mt-3 text-sm text-slate-500">You have not submitted this assignment.</p>
      <?php else: ?>
        <div class="mt-3 space-y-3 text-sm">
          <div class="flex justify-between"><span class="text-slate-500">Status</span><?= status_badge($submission['status']) ?></div>
          <div class="flex justify-between"><span class="text-slate-500">Submitted</span><span><?= e(date_fmt($submission['submitted_at'], true)) ?></span></div>
          <div class="flex justify-between"><span class="text-slate-500">Attempts</span><span><?= (int) $submission['attempts'] ?></span></div>
          <?php if ($submission['score'] !== null): ?>
            <div class="flex justify-between"><span class="text-slate-500">Score</span><span class="font-bold text-brand-700"><?= e($submission['score']) ?> / <?= e($assignment['max_score']) ?></span></div>
          <?php endif; ?>
        </div>
        <?php if ($submission['feedback']): ?>
          <div class="alert alert-info mt-5 block"><p class="mb-1 text-xs font-bold uppercase tracking-wide">Instructor feedback</p><p class="text-sm leading-6"><?= e($submission['feedback']) ?></p></div>
        <?php endif; ?>
      <?php endif; ?>
    </div>
  </aside>
</div>
