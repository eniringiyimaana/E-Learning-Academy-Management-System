<?php /** @var array $rows $config */ $columns = $config['columns']; $readonly = !empty($config['readonly']); ?>
<div class="mb-7 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
  <div><h2 class="text-2xl font-bold"><?= e($config['label']) ?></h2><p class="mt-1 text-sm text-slate-500">Manage <?= e(strtolower($config['label'])) ?> across the Academy.</p></div>
  <?php if (!$readonly): ?><a href="<?= route('admin/entity&entity=' . $entity . '&action=form') ?>" class="btn-primary"><?= icon('plus', 'h-4 w-4') ?> Add new</a><?php endif; ?>
</div>

<?php partial('table_filters', ['fields' => $filterFields, 'hidden' => ['entity' => $entity]]); ?>

<div class="table-wrap">
  <table class="table-academy" id="entity-table">
    <thead><tr><?php foreach ($columns as $label): ?><th><?= e($label) ?></th><?php endforeach; ?><th class="text-right">Actions</th></tr></thead>
    <tbody>
      <?php if (!$rows): ?><tr><td colspan="<?= count($columns) + 1 ?>" class="p-10 text-center text-slate-500">No records found.</td></tr><?php endif; ?>
      <?php foreach ($rows as $row): ?>
        <tr>
          <?php foreach ($columns as $key => $label): ?>
            <td>
              <?php if ($key === 'status' || $key === 'payment_status'): ?><?= status_badge((string) ($row[$key] ?? '')) ?>
              <?php elseif ($key === 'amount'): ?><?= e(money($row[$key])) ?>
              <?php elseif (in_array($key, ['created_at', 'issued_at', 'submitted_at', 'published_at', 'graded_at', 'due_date', 'transaction_date', 'completed_at', 'received'], true)): ?><?= e(date_fmt($row[$key] ?? null)) ?>
              <?php elseif ($key === 'is_read' || $key === 'downloadable'): ?><?= !empty($row[$key]) ? 'Yes' : 'No' ?>
              <?php elseif ($key === 'description' || $key === 'subject'): ?><?= e(truncate($row[$key] ?? '', 70)) ?>
              <?php else: ?><?= e(truncate((string) ($row[$key] ?? '—'), 60)) ?><?php endif; ?>
            </td>
          <?php endforeach; ?>
          <td>
            <div class="flex flex-wrap justify-end gap-1">
              <?php if ($entity === 'payments'): ?>
                <?php if (($row['status'] ?? '') === 'pending'): ?>
                  <form method="post" action="<?= route('admin/payment-action') ?>" data-confirm="Verify this payment and activate access?"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="do" value="verify"><button class="btn-primary btn-sm" type="submit">Verify</button></form>
                  <form method="post" action="<?= route('admin/payment-action') ?>" data-confirm="Reject this payment?"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="do" value="reject"><input type="hidden" name="reason" value="Reference could not be confirmed"><button class="btn-danger btn-sm" type="submit">Reject</button></form>
                <?php endif; ?>
              <?php elseif ($entity === 'enrollments'): ?>
                <?php if (($row['status'] ?? '') === 'pending'): ?><form method="post" action="<?= route('admin/enrollment-action') ?>"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="do" value="approve"><button class="btn-primary btn-sm" type="submit">Approve</button></form><?php endif; ?>
                <?php if (($row['status'] ?? '') === 'active'): ?><form method="post" action="<?= route('admin/enrollment-action') ?>" data-confirm="Mark this course complete and issue a certificate?"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="do" value="complete"><button class="btn-outline btn-sm" type="submit">Complete</button></form><?php endif; ?>
              <?php elseif ($entity === 'certificates'): ?>
                <?php if (($row['status'] ?? '') === 'active'): ?><form method="post" action="<?= route('admin/certificate-action') ?>" data-confirm="Revoke this certificate?"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="do" value="revoke"><input type="hidden" name="reason" value="Administrative decision"><button class="btn-danger btn-sm" type="submit">Revoke</button></form><?php endif; ?>
              <?php endif; ?>
              <?php if (!$readonly): ?>
                <?php if (in_array($entity, ['users', 'students', 'instructors'], true)): ?>
                  <form method="post" action="<?= route('admin/password-reset') ?>" title="Generate a single-use password reset link"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="entity" value="<?= e($entity) ?>"><button class="btn-outline btn-sm" type="submit"><?= icon('key', 'h-4 w-4') ?> Reset link</button></form>
                  <form method="post" action="<?= route('admin/login-unlock') ?>" title="Clear failed login attempts" data-confirm="Clear failed logins for this account?"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><input type="hidden" name="entity" value="<?= e($entity) ?>"><button class="btn-ghost btn-sm" type="submit"><?= icon('lock', 'h-4 w-4') ?> Unlock</button></form>
                <?php endif; ?>
                <a href="<?= route('admin/entity&entity=' . $entity . '&action=form&id=' . $row['id']) ?>" class="btn-ghost btn-sm" title="Edit"><?= icon('edit', 'h-4 w-4') ?></a>
                <form method="post" action="<?= route('admin/entity&entity=' . $entity . '&action=delete') ?>" data-confirm="Permanently delete this record?"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><button class="btn-ghost btn-sm text-rose-600" type="submit"><?= icon('trash', 'h-4 w-4') ?></button></form>
              <?php endif; ?>
            </div>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => strtolower($config['label'])]); ?>

<?php if ($entity === 'courses'): ?>
<section class="card mt-8 p-6">
  <h3 class="font-bold">Assign an Instructor</h3>
  <form method="post" action="<?= route('admin/assign-instructor') ?>" class="mt-4 grid gap-4 sm:grid-cols-3">
    <?= csrf_field() ?>
    <select class="form-select" name="course_id" required><?php foreach (\App\Core\DB::all('SELECT id,title FROM courses ORDER BY title') as $course): ?><option value="<?= (int) $course['id'] ?>"><?= e($course['title']) ?></option><?php endforeach; ?></select>
    <select class="form-select" name="instructor_id" required><?php foreach (\App\Core\DB::all("SELECT id, CONCAT(first_name,' ',last_name) AS name FROM users WHERE role_id=3 ORDER BY name") as $instructor): ?><option value="<?= (int) $instructor['id'] ?>"><?= e($instructor['name']) ?></option><?php endforeach; ?></select>
    <button class="btn-primary" type="submit">Assign instructor</button>
  </form>
</section>
<?php endif; ?>

<?php if ($entity === 'enrollments'): ?>
<section class="card mt-8 p-6">
  <h3 class="font-bold">Issue a Certificate Manually</h3>
  <p class="mt-1 text-sm text-slate-500">Choose a completed enrollment. Certificates are normally issued automatically.</p>
  <form method="post" action="<?= route('admin/certificate-action') ?>" class="mt-4 flex flex-wrap gap-3">
    <?= csrf_field() ?><input type="hidden" name="do" value="issue">
    <select class="form-select min-w-[280px] flex-1" name="id" required><?php foreach (\App\Core\DB::all("SELECT e.id, CONCAT(u.first_name,' ',u.last_name) AS student, c.title AS course FROM enrollments e JOIN users u ON u.id=e.student_id JOIN courses c ON c.id=e.course_id WHERE e.status='completed' AND e.id NOT IN (SELECT enrollment_id FROM certificates)") as $row): ?><option value="<?= (int) $row['id'] ?>"><?= e($row['student']) ?> — <?= e($row['course']) ?></option><?php endforeach; ?></select>
    <button class="btn-primary" type="submit">Issue certificate</button>
  </form>
</section>
<?php endif; ?>
