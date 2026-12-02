<?php /** @var array $announcements */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">Newsroom</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">News &amp; Announcements</h1>
    <p class="mt-5 text-lg text-slate-200">Programme updates, session reminders and news from YCBN.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy max-w-4xl">
    <?php if (!$announcements): ?>
      <div class="card p-12 text-center text-slate-500">No announcements have been published yet.</div>
    <?php endif; ?>
    <div class="space-y-5">
      <?php foreach ($announcements as $item): ?>
        <article class="card p-7">
          <div class="flex flex-wrap items-center gap-3 text-xs text-slate-500">
            <span class="chip"><?= e(ucfirst($item['type'])) ?></span>
            <span><?= icon('calendar', 'mr-1 inline h-4 w-4') ?><?= e(date_fmt($item['published_at'] ?: $item['created_at'])) ?></span>
            <span>By <?= e($item['author_name']) ?></span>
            <?php if ($item['course_title']): ?><span class="chip"><?= e($item['course_title']) ?></span><?php endif; ?>
          </div>
          <h2 class="mt-3 text-xl font-bold"><?= e($item['title']) ?></h2>
          <p class="mt-3 whitespace-pre-line text-sm leading-7 text-slate-600"><?= e($item['content']) ?></p>
        </article>
      <?php endforeach; ?>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'announcements']); ?>
  </div>
</section>
