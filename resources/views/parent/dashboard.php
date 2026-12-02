<?php /** @var array $students */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Parent overview</h2><p class="mt-1 text-sm text-slate-500">Progress for students linked to your account.</p></div>
<?php if (!$students): ?><section class="card p-10 text-center text-sm text-slate-500">No students are linked to your account yet. Contact the academy registry.</section><?php endif; ?>
<?php foreach ($students as $student): ?>
<section class="card mb-6 p-6"><div class="flex items-center justify-between"><div><h3 class="font-bold"><?= e($student['student_name']) ?></h3><p class="text-xs text-slate-500"><?= e($student['student_id'] ?? '') ?> · <?= e($student['relationship']) ?></p></div><span class="chip"><?= count($student['courses']) ?> courses</span></div>
<div class="mt-4 grid gap-3 sm:grid-cols-2"><?php foreach ($student['courses'] as $course): ?><div class="rounded-xl border border-slate-100 p-4"><div class="flex justify-between"><span class="font-semibold"><?= e($course['title']) ?></span><span class="text-xs text-slate-500"><?= (int) $course['progress_percent'] ?>%</span></div><div class="mt-2 h-1.5 rounded-full bg-slate-100"><div class="h-1.5 rounded-full bg-brand-500" style="width:<?= (int) $course['progress_percent'] ?>%"></div></div><p class="mt-2 text-xs text-slate-400"><?= e($course['status']) ?></p></div><?php endforeach; ?></div></section>
<?php endforeach; ?>
