<?php /** @var string $q @var array $results */ ?>
<div class="mb-8">
  <h1 class="text-3xl font-bold">Search</h1>
  <form method="get" action="<?= url('index.php') ?>" class="mt-5 flex max-w-3xl gap-3">
    <input type="hidden" name="r" value="search">
    <input class="form-input flex-1" name="q" value="<?= e($q) ?>" placeholder="Search courses, topics and announcements…" autofocus>
    <button class="btn-primary"><?= icon('search', 'h-4 w-4') ?> Search</button>
  </form>
</div>
<?php if ($q === ''): ?><p class="text-sm text-slate-500">Enter a keyword to search the academy.</p><?php return; endif; ?>
<?php $sections = ['courses' => 'Courses', 'topics' => 'Discussions', 'announcements' => 'Announcements']; ?>
<?php foreach ($sections as $key => $label): ?>
<section class="card mb-6 p-6">
  <h2 class="font-bold"><?= e($label) ?> <span class="chip"><?= count($results[$key]) ?></span></h2>
  <div class="mt-4 grid gap-3 sm:grid-cols-2">
    <?php if (!$results[$key]): ?><p class="text-sm text-slate-500">No matches.</p><?php endif; ?>
    <?php foreach ($results[$key] as $row): ?>
      <?php $link = $key === 'courses' ? route('course', ['id' => $row['id']]) : ($key === 'topics' ? route('forum/topic', ['id' => $row['id']]) : route('student/announcements')); ?>
      <a href="<?= e($link) ?>" class="rounded-xl border border-slate-100 p-4 hover:bg-slate-50">
        <span class="block font-semibold"><?= e($row['title']) ?></span>
        <span class="mt-1 block text-xs text-slate-500"><?= e($row['code'] ?? $row['category_name'] ?? '') ?></span>
      </a>
    <?php endforeach; ?>
  </div>
</section>
<?php endforeach; ?>
