<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Class attendance</h2><p class="mt-1 text-sm text-slate-500">Presence recorded from live classroom sessions.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<?php foreach ($rows as $row): ?>
<section class="card mb-5 p-6">
  <div class="flex flex-wrap items-center justify-between gap-3">
    <div><h3 class="font-bold"><?= e($row['title']) ?></h3><p class="text-xs text-slate-500"><?= e($row['course_title']) ?> · <?= date_fmt($row['scheduled_at'], true) ?> · <?= e($row['instructor_name']) ?></p></div>
    <span class="chip"><?= (int) $row['students'] ?> students · <?= (int) $row['total'] ?> total</span>
  </div>
  <div class="table-wrap mt-4"><table class="table-academy"><thead><tr><th>Participant</th><th>Role</th><th>First seen</th><th>Last seen</th><th>Minutes</th></tr></thead><tbody>
    <?php if (!$row['participants']): ?><tr><td colspan="5" class="p-6 text-center text-slate-500">No presence recorded.</td></tr><?php endif; ?>
    <?php foreach ($row['participants'] as $p): ?><tr><td class="font-semibold"><?= e($p['name']) ?></td><td><?= e($p['role']) ?></td><td><?= date_fmt($p['created_at'], true) ?></td><td><?= date_fmt($p['left_at'] ?: $p['last_seen_at'], true) ?></td><td><?= (int) $p['minutes'] ?></td></tr><?php endforeach; ?>
  </tbody></table></div>
</section>
<?php endforeach; ?>
<div class="mt-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'sessions']); ?></div>
