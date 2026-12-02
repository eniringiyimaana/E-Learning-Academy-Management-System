<?php /** @var array $exam $exams $rows */ $examId = (int) ($exam['id'] ?? 0); ?>
<div class="mb-7"><a href="<?= route('instructor/exams') ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> Examinations</a><h2 class="mt-2 text-2xl font-bold">Questions</h2><p class="mt-1 text-sm text-slate-500">Support multiple choice, true/false, short answer, essay and matching.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>

<?php if ($exam): ?>
<div class="grid gap-6 xl:grid-cols-[1fr_400px]">
  <div>
    <div class="table-wrap">
      <table class="table-academy"><thead><tr><th>#</th><th>Question</th><th>Type</th><th>Marks</th><th></th></tr></thead><tbody>
        <?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No questions added yet.</td></tr><?php endif; ?>
        <?php foreach ($rows as $index => $row): ?>
          <tr><td><?= $index + 1 ?></td><td><p class="text-sm"><?= e($row['question']) ?></p><p class="text-xs text-slate-400">Answer: <?= e($row['correct_answer'] ?: '—') ?></p></td><td><span class="chip"><?= e(str_replace('_', ' ', $row['type'])) ?></span></td><td><?= e($row['points']) ?></td><td class="text-right"><form method="post" action="<?= route('instructor/question-save') ?>" data-confirm="Delete this question?"><?= csrf_field() ?><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="exam" value="<?= $examId ?>"><button class="btn-ghost btn-sm text-rose-600" type="submit"><?= icon('trash', 'h-4 w-4') ?></button></form></td></tr>
        <?php endforeach; ?>
      </tbody></table>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'questions']); ?>
  </div>
  <aside class="card h-fit p-6">
    <h3 class="font-bold">Add question</h3>
    <form method="post" action="<?= route('instructor/question-save') ?>" class="mt-5 space-y-4"><?= csrf_field() ?><input type="hidden" name="exam_id" value="<?= $examId ?>">
      <div><label class="form-label" for="type">Question type</label><select class="form-select" id="type" name="type" data-question-type><?php foreach (['multiple_choice' => 'Multiple choice', 'true_false' => 'True / false', 'short_answer' => 'Short answer', 'essay' => 'Essay', 'matching' => 'Matching'] as $value => $label): ?><option value="<?= $value ?>"><?= e($label) ?></option><?php endforeach; ?></select></div>
      <div><label class="form-label" for="question">Question text *</label><textarea class="form-textarea" id="question" name="question" required></textarea></div>
      <div data-options-block><label class="form-label" for="choices">Choices <span class="font-normal text-slate-400">(separate with |)</span></label><input class="form-input" id="choices" name="choices" placeholder="Option A|Option B|Option C"></div>
      <div><label class="form-label" for="correct_answer">Correct answer</label><input class="form-input" id="correct_answer" name="correct_answer" placeholder="Exact choice text, True/False, or expected answer"></div>
      <div><label class="form-label" for="matching_pairs">Matching pairs (optional)</label><input class="form-input" id="matching_pairs" name="matching_pairs" placeholder="A=1|B=2"></div>
      <div class="grid grid-cols-2 gap-3"><div><label class="form-label" for="points">Marks</label><input class="form-input" type="number" step="0.01" name="points" value="1"></div><div><label class="form-label" for="sort_order">Order</label><input class="form-input" type="number" name="sort_order" value="0"></div></div>
      <button class="btn-primary btn-block" type="submit"><?= icon('plus', 'h-4 w-4') ?> Add question</button>
    </form>
  </aside>
</div>
<?php else: ?>
  <div class="card p-12 text-center text-sm text-slate-500">Select an examination to manage its questions.</div>
<?php endif; ?>
