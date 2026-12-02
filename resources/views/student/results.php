<?php /** @var array $exams $assignments */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">My Results</h2><p class="mt-1 text-sm text-slate-500">Examination scores and graded assignment feedback.</p></div>

<section class="card mb-8">
  <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Examination Results</h3></div>
  <?php partial('table_filters', ['fields' => [
    ['name' => 'q_exams', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Exam or course…'],
    ['name' => 'result', 'label' => 'Result', 'type' => 'select', 'options' => ['passed' => 'Passed', 'failed' => 'Failed'], 'empty' => 'All results', 'width' => 'w-44'],
  ]]); ?>
  <div class="table-wrap rounded-none border-0">
    <table class="table-academy">
      <thead><tr><th>Examination</th><th>Course</th><th>Submitted</th><th>Score</th><th>Result</th></tr></thead>
      <tbody>
        <?php if (!$exams): ?><tr><td colspan="5" class="p-8 text-center text-slate-500">No examination results yet.</td></tr><?php endif; ?>
        <?php foreach ($exams as $exam): ?>
          <?php $pass = (float) $exam['score'] >= (float) $exam['pass_score']; ?>
          <tr>
            <td class="font-semibold"><?= e($exam['exam_title']) ?></td>
            <td class="text-slate-600"><?= e($exam['course_title']) ?></td>
            <td class="text-slate-500"><?= e(date_fmt($exam['submitted_at'], true)) ?></td>
            <td class="font-bold"><?= number_format((float) $exam['score'], 1) ?> / <?= e($exam['max_score']) ?></td>
            <td><?= status_badge($pass ? 'passed' : 'failed') ?></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $examPaginator, 'label' => 'exam results']); ?></div>
</section>

<section class="card">
  <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Graded Assignments</h3></div>
  <?php partial('table_filters', ['fields' => [
    ['name' => 'q_assignments', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Assignment or course…'],
  ]]); ?>
  <div class="table-wrap rounded-none border-0">
    <table class="table-academy">
      <thead><tr><th>Assignment</th><th>Course</th><th>Score</th><th>Graded</th></tr></thead>
      <tbody>
        <?php if (!$assignments): ?><tr><td colspan="4" class="p-8 text-center text-slate-500">No graded assignments yet.</td></tr><?php endif; ?>
        <?php foreach ($assignments as $item): ?>
          <tr>
            <td class="font-semibold"><?= e($item['assignment_title']) ?></td>
            <td class="text-slate-600"><?= e($item['course_title']) ?></td>
            <td class="font-bold text-brand-700"><?= e($item['score']) ?> / <?= e($item['max_score']) ?></td>
            <td class="text-slate-500"><?= e(date_fmt($item['graded_at'])) ?></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $assignmentPaginator, 'label' => 'graded assignments']); ?></div>
</section>
