<?php /** @var array $rows @var array $courses */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Grading rubrics</h2><p class="mt-1 text-sm text-slate-500">Define criteria as <code>Name|points</code>, one per line.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">New rubric</h3><form method="post" action="<?= route('instructor/rubric-save') ?>" class="mt-4 grid gap-4"><?= csrf_field() ?>
  <select class="form-select" name="course_id" required><option value="">Choose course…</option><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>"><?= e($course['title']) ?></option><?php endforeach; ?></select>
  <input class="form-input" name="title" placeholder="Rubric title" required>
  <textarea class="form-textarea" name="criteria" rows="5" placeholder="Research quality|30&#10;Analysis|40&#10;Presentation|30" required></textarea>
  <button class="btn-primary"><?= icon('plus', 'h-4 w-4') ?> Save rubric</button>
</form></section>
<section class="card divide-y divide-slate-100">
<?php if (!$rows): ?><p class="p-8 text-center text-sm text-slate-500">No rubrics yet.</p><?php endif; ?>
<?php foreach ($rows as $row): $criteria = json_decode($row['criteria_json'], true) ?: []; ?>
<article class="p-6"><div class="flex items-center justify-between"><h3 class="font-bold"><?= e($row['title']) ?></h3><span class="chip"><?= e($row['course_title']) ?> · <?= (float) $row['total_points'] ?> pts</span></div><ul class="mt-3 grid gap-2 sm:grid-cols-3"><?php foreach ($criteria as $c): ?><li class="rounded-lg bg-slate-50 px-3 py-2 text-sm"><?= e($c['label']) ?> <span class="float-right text-slate-500"><?= (float) $c['points'] ?></span></li><?php endforeach; ?></ul></article>
<?php endforeach; ?>
</section>
