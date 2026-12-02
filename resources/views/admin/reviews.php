<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Course reviews</h2><p class="mt-1 text-sm text-slate-500">Approve reviews before they appear on public course pages.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card divide-y divide-slate-100">
<?php if (!$rows): ?><p class="p-10 text-center text-sm text-slate-500">No reviews yet.</p><?php endif; ?>
<?php foreach ($rows as $row): ?>
<article class="p-6"><div class="flex flex-wrap items-center justify-between gap-2"><h3 class="font-semibold"><?= e($row['course_title']) ?> · <?= e($row['student_name']) ?></h3><div class="flex items-center gap-2"><span class="chip"><?= str_repeat('★', (int) $row['rating']) ?></span><?= status_badge($row['status']) ?></div></div><h4 class="mt-2 text-sm font-semibold"><?= e($row['title']) ?></h4><p class="mt-1 text-sm text-slate-600"><?= e($row['body']) ?></p>
<form method="post" action="<?= route('admin/review-moderate') ?>" class="mt-4 flex gap-2"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><button class="btn-primary btn-sm" name="do" value="approved">Approve</button><button class="btn-outline btn-sm" name="do" value="rejected">Reject</button></form></article>
<?php endforeach; ?>
</section>
<div class="mt-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'reviews']); ?></div>
