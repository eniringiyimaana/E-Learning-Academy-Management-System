<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Announcements</h2><p class="mt-1 text-sm text-slate-500">News from the Academy and your instructors.</p></div>
<div class="mx-auto max-w-4xl space-y-5">
  <?php if (!$rows): ?><div class="card p-12 text-center text-slate-500">No announcements yet.</div><?php endif; ?>
  <?php foreach ($rows as $row): ?>
    <article class="card p-6">
      <div class="flex flex-wrap gap-3 text-xs text-slate-500">
        <span class="chip"><?= e(ucfirst($row['type'])) ?></span>
        <?php if ($row['course_title']): ?><span class="chip"><?= e($row['course_title']) ?></span><?php endif; ?>
        <span><?= e(date_fmt($row['published_at'] ?: $row['created_at'], true)) ?></span>
        <span>By <?= e($row['author_name']) ?></span>
      </div>
      <h3 class="mt-3 text-lg font-bold"><?= e($row['title']) ?></h3>
      <p class="mt-2 whitespace-pre-line text-sm leading-7 text-slate-600"><?= e($row['content']) ?></p>
    </article>
  <?php endforeach; ?>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'announcements']); ?>
