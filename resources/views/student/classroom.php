<?php /** @var array $rows $courses $pagination $filterFields */ ?>
<div class="mb-7 flex flex-wrap items-start justify-between gap-4">
  <div>
    <h2 class="text-2xl font-bold">Live Classroom</h2>
    <p class="mt-1 text-sm text-slate-500">Join your instructor live and ask questions in chat. Recordings are saved by the instructor on their own computer.</p>
  </div>
  <a class="btn-outline" href="<?= route('student/dashboard') ?>"><?= icon('arrow-left', 'h-4 w-4') ?> Dashboard</a>
</div>

<?php partial('table_filters', ['fields' => $filterFields]); ?>

<div class="table-wrap">
  <table class="table-academy">
    <thead><tr><th>Session</th><th>Course</th><th>Instructor</th><th>Time</th><th>Status</th><th></th></tr></thead>
    <tbody>
      <?php if (!$rows): ?>
        <tr><td colspan="6" class="p-10 text-center text-slate-500">No classroom sessions for your courses yet.</td></tr>
      <?php endif; ?>
      <?php foreach ($rows as $row): ?>
        <?php
          $status = (string) $row['status'];
          $ready = ($row['recording_status'] ?? '') === 'ready';
          $badge = $status === 'live' ? 'bg-rose-50 text-rose-700' : ($status === 'scheduled' ? 'bg-amber-50 text-amber-700' : 'bg-slate-100 text-slate-600');
        ?>
        <tr>
          <td class="max-w-[280px]">
            <p class="font-semibold"><?= e($row['title']) ?></p>
            <?php if (!empty($row['description'])): ?><p class="mt-0.5 line-clamp-1 text-xs text-slate-400"><?= e($row['description']) ?></p><?php endif; ?>
          </td>
          <td class="text-sm"><?= e($row['course_title']) ?></td>
          <td class="text-sm text-slate-500"><?= e($row['instructor_name'] ?: 'Instructor') ?></td>
          <td class="text-xs text-slate-500"><?= !empty($row['scheduled_at']) ? e(date_fmt($row['scheduled_at'])) : '—' ?></td>
          <td>
            <?php if ($status === 'live'): ?>
              <span class="chip <?= $badge ?>">● Live now</span>
            <?php elseif ($status === 'ended' && $ready): ?>
              <span class="chip bg-emerald-50 text-emerald-700">Old recording</span>
            <?php elseif ($status === 'ended'): ?>
              <span class="chip <?= $badge ?>">Class ended</span>
            <?php else: ?>
              <span class="chip <?= $badge ?>">Upcoming</span>
            <?php endif; ?>
          </td>
          <td class="text-right">
            <?php if ($status === 'live'): ?>
              <a class="btn-primary btn-sm" href="<?= route('student/classroom-live&id=' . (int) $row['id']) ?>">Join class</a>
            <?php elseif ($ready): ?>
              <a class="btn-outline btn-sm" href="<?= route('student/classroom-live&id=' . (int) $row['id']) ?>">Watch</a>
            <?php else: ?>
              <a class="btn-ghost btn-sm" href="<?= route('student/classroom-live&id=' . (int) $row['id']) ?>">View room</a>
            <?php endif; ?>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'classroom sessions']); ?>
