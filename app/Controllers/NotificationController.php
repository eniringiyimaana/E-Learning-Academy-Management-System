<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;

final class NotificationController extends Controller
{
    public function index(): void
    {
        $role = auth()->role();
        if (is_post()) {
            $this->csrfOrFail();
            $id = $this->int('id');
            if ($id > 0) {
                DB::query('UPDATE notifications SET is_read=1, read_at=NOW() WHERE id=? AND user_id=?', [$id, auth()->id()]);
                flash('success', 'Notification marked as read.');
            }
            $this->go('notifications');
        }
        [$sql, $params] = TableQuery::where(
            'SELECT * FROM notifications WHERE user_id=? ORDER BY is_read ASC, created_at DESC',
            [auth()->id()],
            ['title', 'body', 'type']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $this->render('shared/notifications', [
            'title' => t('nav.notifications', 'Notifications'), 'active' => 'notifications',
            'role' => $role, 'rows' => $pagination['rows'], 'pagination' => $pagination,
            'filterFields' => [
                ['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Title or message…'],
            ],
        ], 'dashboard');
    }

    public function read(): void
    {
        $this->csrfOrFail();
        $id = $this->int('id');
        DB::query('UPDATE notifications SET is_read=1, read_at=NOW() WHERE id=? AND user_id=?', [$id, auth()->id()]);
        $this->json(['ok' => true]);
    }

    public function readAll(): void
    {
        $this->csrfOrFail();
        DB::query('UPDATE notifications SET is_read=1, read_at=NOW() WHERE user_id=? AND is_read=0', [auth()->id()]);
        flash('success', 'All notifications marked as read.');
        $this->go('notifications');
    }

    public function languageSave(): void
    {
        $this->csrfOrFail();
        $locale = (string) ($_POST['locale'] ?? 'en');
        if (!array_key_exists($locale, config('app.i18n.available', ['en' => 'English']))) {
            flash('error', 'That language is not available.');
            $this->go('notifications');
        }
        $_SESSION['locale'] = $locale;
        if (auth()->id()) {
            DB::query('UPDATE users SET language=? WHERE id=?', [$locale, auth()->id()]);
        }
        flash('success', 'Language updated.');
        $this->go('notifications');
    }
}
