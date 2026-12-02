<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Student Submissions</h2><p class="mt-1 text-sm text-slate-500">Review files, award marks and provide feedback.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>Student</th><th>Assignment</th><th>Submitted</th><th>Status</th><th class="text-right">Action</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No submissions received.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <tr>
        <td><p class="font-semibold"><?= e($row['student_name']) ?></p><p class="font-mono text-xs text-slate-400"><?= e($row['student_id']) ?></p></td>
        <td><p class="text-sm"><?= e($row['assignment_title']) ?></p><p class="text-xs text-slate-400"><?= e($row['course_title']) ?></p></td>
        <td class="text-xs text-slate-500"><?= e(date_fmt($row['submitted_at'], true)) ?></td>
        <td><?= status_badge($row['status']) ?><?php if ($row['score'] !== null): ?><p class="mt-1 text-xs font-semibold"><?= e($row['score']) ?>/<?= e($row['max_score']) ?></p><?php endif; ?></td>
        <td class="text-right"><button class="btn-primary btn-sm" data-modal-open="grade-<?= (int) $row['id'] ?>"><?= icon('edit', 'h-4 w-4') ?> Grade</button></td>
      </tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'submissions']); ?>

<?php foreach ($rows as $row): ?>
<div id="grade-<?= (int) $row['id'] ?>" data-modal class="fixed inset-0 z-[90] hidden flex items-center justify-center bg-slate-900/50 p-4">
  <div class="card w-full max-w-lg p-6">
    <div class="flex items-center justify-between"><div><h3 class="text-lg font-bold">Grade submission</h3><p class="text-xs text-slate-500"><?= e($row['student_name']) ?> · <?= e($row['assignment_title']) ?></p></div><button class="btn-ghost btn-sm" data-modal-close><?= icon('x', 'h-4 w-4') ?></button></div>
    <?php if ($row['file_path']): ?><a class="mt-3 inline-flex items-center gap-1 text-xs font-semibold text-brand-700" href="<?= e(upload_url($row['file_path'])) ?>" target="_blank"><?= icon('download', 'h-4 w-4') ?> Download submitted file</a><?php endif; ?>
    <form method="post" action="<?= route('instructor/grade') ?>" class="mt-5 space-y-4"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>">
      <div><label class="form-label" for="score-<?= (int) $row['id'] ?>">Score (out of <?= e($row['max_score']) ?>)</label><input class="form-input" id="score-<?= (int) $row['id'] ?>" type="number" step="0.01" max="<?= e($row['max_score']) ?>" name="score" value="<?= e($row['score'] ?? '') ?>" required></div>
      <div><label class="form-label" for="feedback-<?= (int) $row['id'] ?>">Feedback</label><textarea class="form-textarea" id="feedback-<?= (int) $row['id'] ?>" name="feedback"><?= e($row['feedback'] ?? '') ?></textarea></div>
      <button class="btn-primary btn-block" type="submit">Save grade &amp; notify student</button>
    </form>
  </div>
</div>
<?php endforeach; ?>
