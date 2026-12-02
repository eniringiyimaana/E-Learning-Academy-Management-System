<?php /** @var array $quiz @var array $attempt @var array $questions */ ?>
<div class="mb-6 flex flex-wrap items-center justify-between gap-3"><div><h2 class="text-2xl font-bold"><?= e($quiz['title']) ?></h2><p class="text-sm text-slate-500">Attempt #<?= (int) $attempt['attempt_number'] ?> · <?= count($questions) ?> questions</p></div><span class="chip" id="quiz-timer" data-deadline="<?= e($attempt['deadline_at']) ?>">Time remaining: —</span></div>
<form method="post" action="<?= route('student/quiz-submit') ?>" class="space-y-5"><?= csrf_field() ?><input type="hidden" name="attempt_id" value="<?= (int) $attempt['id'] ?>">
<?php foreach ($questions as $i => $question): ?>
<section class="card p-6">
  <h3 class="font-semibold"><?= ($i + 1) . '. ' . e($question['question']) ?></h3>
  <p class="mt-1 text-xs text-slate-400"><?= (float) $question['points'] ?> points · <?= e(str_replace('_', ' ', $question['type'])) ?></p>
  <?php if (in_array($question['type'], ['multiple_choice', 'true_false', 'matching'], true)): ?>
    <div class="mt-4 space-y-2"><?php foreach ($question['options'] as $option): ?><label class="flex items-start gap-3 rounded-xl border border-slate-100 p-3 text-sm hover:bg-slate-50"><input type="radio" name="answer_<?= (int) $question['id'] ?>" value="<?= (int) $option['id'] ?>" class="mt-1"> <?= e($option['option_text']) ?></label><?php endforeach; ?></div>
  <?php else: ?>
    <textarea class="form-textarea mt-4" name="text_<?= (int) $question['id'] ?>" rows="<?= $question['type'] === 'essay' ? 6 : 2 ?>" placeholder="Your answer"></textarea>
  <?php endif; ?>
</section>
<?php endforeach; ?>
<button class="btn-primary"><?= icon('check', 'h-4 w-4') ?> Submit quiz</button>
</form>
<script>
(function(){var el=document.getElementById('quiz-timer');if(!el)return;var end=new Date(el.dataset.deadline.replace(' ','T')).getTime();function tick(){var left=Math.max(0,end-Date.now());var m=Math.floor(left/60000),s=Math.floor(left%60000/1000);el.textContent='Time remaining: '+m+':'+(s<10?'0':'')+s;if(left===0){document.querySelector('form').submit();}}tick();setInterval(tick,1000);})();
</script>
