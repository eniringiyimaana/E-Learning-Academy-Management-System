<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Services\MessageAttachments;

final class MessageController extends Controller
{
    public function download(): void
    {
        $id = $this->int('id');
        if ($id <= 0) { abort(404, 'Select an attachment to download.'); }
        MessageAttachments::download($id);
    }
}
