<?php /** @var array $rows $courses $pagination $filterFields */ ?>
<div class="mb-7 flex flex-wrap items-start justify-between gap-4">
  <div>
    <h2 class="text-2xl font-bold">Live Classroom</h2>
    <p class="mt-1 text-sm text-slate-500">Schedule a live class and open a private video room for your enrolled students.</p>
  </div>
  <a class="btn-outline" href="<?= route('instructor/dashboard') ?>"><?= icon('arrow-left', 'h-4 w-4') ?> Dashboard</a>
</div>

<div class="mb-5 rounded-2xl border border-brand-100 bg-brand-50/70 p-4 text-sm text-brand-900">
  <?= icon('info', 'h-4 w-4 mr-2 inline') ?>
  Live video runs in an embedded Jitsi room. Use a stable internet connection, allow camera and microphone access, and keep the room tab open during the session. Recordings, if needed, are handled inside Jitsi or saved by the instructor — nothing is uploaded to this hosting account.
</div>

<div class="grid gap-6 xl:grid-cols-[1fr_340px]">
  <div>
    <?php partial('table_filters', ['fields' => $filterFields]); ?>
    <div class="table-wrap">
      <table class="table-academy">
        <thead><tr><th>Session</th><th>Course</th><th>Scheduled</th><th>Status</th><th>Attendees</th><th>Recording</th><th></th></tr></thead>
        <tbody>
          <?php if (!$rows): ?>
            <tr><td colspan="7" class="p-10 text-center text-slate-500">No classroom sessions yet. Schedule your first class using the form.</td></tr>
          <?php endif; ?>
          <?php foreach ($rows as $row): ?>
            <?php
              $status = (string) $row['status'];
              $badge = $status === 'live' ? 'bg-rose-50 text-rose-700' : ($status === 'scheduled' ? 'bg-amber-50 text-amber-700' : 'bg-slate-100 text-slate-600');
              $recording = (string) ($row['recording_status'] ?? 'none');
            ?>
            <tr>
              <td class="max-w-[260px]">
                <p class="font-semibold"><?= e($row['title']) ?></p>
                <?php if (!empty($row['description'])): ?><p class="mt-0.5 line-clamp-1 text-xs text-slate-400"><?= e($row['description']) ?></p><?php endif; ?>
              </td>
              <td class="text-sm"><?= e($row['course_title']) ?></td>
              <td class="text-xs text-slate-500"><?= !empty($row['scheduled_at']) ? e(date_fmt($row['scheduled_at'])) : '—' ?></td>
              <td><span class="chip <?= $badge ?>"><?= $status === 'live' ? '● Live now' : ucfirst($status) ?></span></td>
              <td class="text-center text-sm font-semibold"><?= (int) $row['attendees'] ?></td>
              <td class="text-xs">
                <?php if ($recording === 'ready'): ?>
                  <a class="font-semibold text-brand-600 hover:underline" href="<?= route('classroom/recording&id=' . (int) $row['id']) ?>">Watch old file</a>
                <?php else: ?>
                  <span class="text-slate-400">—</span>
                <?php endif; ?>
              </td>
              <td class="text-right">
                <div class="flex flex-wrap items-center justify-end gap-2">
                  <a class="btn-primary btn-sm" href="<?= route('instructor/classroom-live&id=' . (int) $row['id']) ?>">
                    <?= $status === 'live' ? 'Join live' : 'Open room' ?>
                  </a>
                  <a class="btn-outline btn-sm" href="<?= route('instructor/classroom-form&id=' . (int) $row['id']) ?>"><?= icon('edit', 'h-4 w-4') ?> Edit</a>
                  <?php if ($status === 'live'): ?>
                    <span class="text-[11px] text-slate-400">End class to delete</span>
                  <?php else: ?>
                    <form method="post" action="<?= route('classroom/delete') ?>" onsubmit="return confirm('Delete this live class and its chat history?');">
                      <?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>">
                      <button class="btn-ghost btn-sm text-rose-600 hover:bg-rose-50" type="submit"><?= icon('trash', 'h-4 w-4') ?> Delete</button>
                    </form>
                  <?php endif; ?>
                </div>
              </td>
            </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'classroom sessions']); ?>
  </div>

  <aside class="card h-fit p-6">
    <h3 class="font-bold">Schedule a class</h3>
    <p class="mt-1 text-xs text-slate-500">Students see the session as soon as it is saved.</p>
    <form method="post" action="<?= route('classroom/schedule') ?>" class="mt-5 space-y-4"><?= csrf_field() ?>
      <div>
        <label class="form-label" for="course_id">Course</label>
        <select class="form-select" id="course_id" name="course_id" required>
          <option value="">Choose a course…</option>
          <?php foreach ($courses as $course): ?>
            <option value="<?= (int) $course['id'] ?>"><?= e($course['title']) ?></option>
          <?php endforeach; ?>
        </select>
      </div>
      <div>
        <label class="form-label" for="title">Session title</label>
        <input class="form-input" id="title" name="title" placeholder="e.g. Speaking practice — Part 2" required>
      </div>
      <div>
        <label class="form-label" for="scheduled_at">Date and time</label>
        <input class="form-input" type="datetime-local" id="scheduled_at" name="scheduled_at">
      </div>
      <div>
        <label class="form-label" for="description">Description</label>
        <textarea class="form-input" id="description" name="description" rows="3" placeholder="What will you cover?"></textarea>
      </div>
      <button class="btn-primary btn-block" type="submit"><?= icon('calendar', 'h-4 w-4') ?> Schedule class</button>
    </form>
  </aside>
</div>
