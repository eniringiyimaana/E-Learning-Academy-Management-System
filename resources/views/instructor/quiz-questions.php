<?php /** @var array $quiz @var array $rows @var array $bank */ ?>
<div class="mb-6"><a class="text-xs font-semibold text-brand-700 hover:underline" href="<?= route('instructor/quizzes') ?>">← Quizzes</a><h2 class="mt-2 text-2xl font-bold">Questions: <?= e($quiz['title']) ?></h2></div>
<section class="card mb-7 p-6">
  <h3 class="font-bold">Add question</h3>
  <form method="post" action="<?= route('instructor/quiz-question-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-2"><?= csrf_field() ?><input type="hidden" name="quiz_id" value="<?= (int) $quiz['id'] ?>">
    <select class="form-select" name="type"><option value="multiple_choice">Multiple choice</option><option value="true_false">True / false</option><option value="short_answer">Short answer</option><option value="essay">Essay</option><option value="matching">Matching</option></select>
    <input class="form-input" type="number" step="0.5" name="points" value="1" placeholder="Points">
    <textarea class="form-textarea sm:col-span-2" name="question" rows="2" placeholder="Question text" required></textarea>
    <textarea class="form-textarea sm:col-span-2" name="options" rows="3" placeholder="One option per line. Prefix the correct option with *"></textarea>
    <input class="form-input" name="explanation" placeholder="Explanation (optional)">
    <select class="form-select" name="bank_item_id"><option value="">Copy from question bank…</option><?php foreach ($bank as $item): ?><option value="<?= (int) $item['id'] ?>"><?= e(truncate($item['question'], 80)) ?></option><?php endforeach; ?></select>
    <button class="btn-primary sm:col-span-2"><?= icon('plus', 'h-4 w-4') ?> Add question</button>
  </form>
</section>
<section class="card divide-y divide-slate-100">
  <?php if (!$rows): ?><p class="p-8 text-center text-sm text-slate-500">No questions yet.</p><?php endif; ?>
  <?php foreach ($rows as $i => $row): ?>
  <article class="p-6"><div class="flex items-start justify-between gap-4"><div><h3 class="font-semibold"><?= ($i + 1) . '. ' . e($row['question']) ?></h3><p class="mt-1 text-xs text-slate-500"><?= e(str_replace('_', ' ', $row['type'])) ?> · <?= (float) $row['points'] ?> points</p></div><form method="post" action="<?= route('instructor/quiz-question-delete') ?>"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><button class="btn-ghost btn-sm text-rose-600" onclick="return confirm('Remove this question?')">Delete</button></form></div>
    <?php if ($row['options']): ?><ul class="mt-3 space-y-1 text-sm text-slate-600"><?php foreach ($row['options'] as $option): ?><li><?= $option['is_correct'] ? '✓' : '○' ?> <?= e($option['option_text']) ?></li><?php endforeach; ?></ul><?php endif; ?>
  </article>
  <?php endforeach; ?>
</section>
