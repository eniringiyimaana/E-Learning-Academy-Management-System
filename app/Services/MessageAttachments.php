<?php
namespace App\Services;

use App\Core\DB;

/**
 * Shared handling for files attached to internal messages.
 *
 * Files live under storage/message-attachments, outside the web root, so the
 * only way to retrieve one is through download() after checking that the user
 * is the sender, the recipient or staff. A narrow extension allowlist and MIME
 * signature check keep uploaded content inert.
 */
final class MessageAttachments
{
    private const MIME_BY_EXTENSION = [
        'pdf'  => 'application/pdf',
        'doc'  => 'application/msword',
        'docx' => 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'ppt'  => 'application/vnd.ms-powerpoint',
        'pptx' => 'application/vnd.openxmlformats-officedocument.presentationml.presentation',
        'txt'  => 'text/plain',
        'csv'  => 'text/csv',
        'xlsx' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        'jpg'  => 'image/jpeg',
        'jpeg' => 'image/jpeg',
        'png'  => 'image/png',
        'webp' => 'image/webp',
        'gif'  => 'image/gif',
        'mp3'  => 'audio/mpeg',
        'mp4'  => 'video/mp4',
        'zip'  => 'application/zip',
    ];

    private const BAD_MIMES = [
        'text/html', 'application/x-php', 'application/x-httpd-php', 'text/x-php',
    ];

    public static function allowedExtensions(): array
    {
        $docs = config('app.uploads.docs', []);
        $images = config('app.uploads.images', []);
        return array_values(array_unique(array_merge(
            is_array($docs) ? $docs : [],
            is_array($images) ? $images : [],
            ['mp3', 'mp4', 'zip']
        )));
    }

    /**
     * @return array{path:string,name:string,size:int,mime:string}|null
     */
    public static function store(array $file): ?array
    {
        if (!isset($file['error']) || is_array($file['error']) || (int) $file['error'] === UPLOAD_ERR_NO_FILE) {
            return null;
        }
        if ((int) $file['error'] !== UPLOAD_ERR_OK) {
            throw new \RuntimeException('Upload failed with error code ' . (int) $file['error'] . '.');
        }

        $maxSize = (int) config('app.uploads.max_size', 15 * 1024 * 1024);
        $size = max(0, (int) ($file['size'] ?? 0));
        if ($size > $maxSize) {
            throw new \RuntimeException('The file is too large. Maximum size is ' . round($maxSize / 1048576, 1) . ' MB.');
        }

        $tmp = (string) ($file['tmp_name'] ?? '');
        if ($tmp === '' || !is_uploaded_file($tmp)) {
            throw new \RuntimeException('Invalid upload request.');
        }

        $original = basename(str_replace('\\', '/', (string) ($file['name'] ?? '')));
        $extension = strtolower(pathinfo($original, PATHINFO_EXTENSION));
        if (!in_array($extension, self::allowedExtensions(), true)) {
            throw new \RuntimeException('File type .' . $extension . ' is not allowed.');
        }

        $mime = self::detectMime($tmp);
        if ($mime !== null && in_array($mime, self::BAD_MIMES, true)) {
            throw new \RuntimeException('This file type is not permitted for security reasons.');
        }

        $directory = ROOT . '/storage/message-attachments';
        if (!is_dir($directory) && !mkdir($directory, 0775, true) && !is_dir($directory)) {
            throw new \RuntimeException('Could not prepare attachment storage.');
        }

        $storedName = safe_file_name($original);
        $target = $directory . '/' . $storedName;
        if (!move_uploaded_file($tmp, $target)) {
            throw new \RuntimeException('Could not save the uploaded file.');
        }
        @chmod($target, 0644);

        $clean = preg_replace('/[\x00-\x1F\x7F]/u', '', $original) ?: $original;
        return [
            'path' => 'message-attachments/' . $storedName,
            'name' => mb_substr($clean, 0, 255),
            'size' => $size,
            'mime' => self::mimeFor($extension),
        ];
    }

    public static function download(int $messageId): void
    {
        $message = DB::one('SELECT * FROM messages WHERE id=? LIMIT 1', [$messageId]);
        if (!$message || empty($message['attachment'])) {
            abort(404, 'That message attachment does not exist.');
        }

        $role = (string) auth()->role();
        $isStaff = in_array($role, ['admin', 'super_admin'], true);
        $userId = auth()->id();
        if (!$isStaff && (int) $message['sender_id'] !== $userId && (int) $message['receiver_id'] !== $userId) {
            abort(403, 'You cannot access this attachment.');
        }

        $storageRoot = realpath(ROOT . '/storage');
        $fullPath = realpath(ROOT . '/storage/' . ltrim((string) $message['attachment'], '/'));
        if (!$storageRoot || !$fullPath || !is_file($fullPath)
            || !str_starts_with($fullPath, $storageRoot . DIRECTORY_SEPARATOR)) {
            abort(404, 'The attachment file is no longer available.');
        }

        $name = preg_replace('/[\x00-\x1F\x7F]/u', '', (string) ($message['attachment_name'] ?? '')) ?: '';
        $name = basename(str_replace('\\', '/', $name));
        if ($name === '' || $name === '.' || $name === '..') { $name = 'attachment'; }

        $asciiName = str_replace(['"', '\\', ';'], '_', preg_replace('/[^\x20-\x7E]/', '_', $name) ?: 'attachment');
        $mime = self::mimeFor(strtolower(pathinfo($fullPath, PATHINFO_EXTENSION)));

        log_activity('download', 'messages', 'Downloaded attachment from message #' . $messageId);

        while (ob_get_level()) { ob_end_clean(); }
        header('Content-Type: ' . $mime);
        header('Content-Disposition: attachment; filename="' . $asciiName . '"; filename*=UTF-8\'\'' . rawurlencode($name));
        header('Content-Length: ' . (string) filesize($fullPath));
        header('Cache-Control: private, no-store, max-age=0');
        header('X-Content-Type-Options: nosniff');
        readfile($fullPath);
        exit;
    }

    private static function mimeFor(string $extension): string
    {
        return self::MIME_BY_EXTENSION[$extension] ?? 'application/octet-stream';
    }

    private static function detectMime(string $path): ?string
    {
        if (class_exists(\finfo::class)) {
            return (string) (new \finfo(FILEINFO_MIME_TYPE))->file($path) ?: null;
        }
        if (function_exists('mime_content_type')) {
            $mime = @mime_content_type($path);
            if (is_string($mime) && $mime !== '') { return $mime; }
        }

        $head = @file_get_contents($path, false, null, 0, 4096);
        if (!is_string($head) || $head === '') { return null; }
        $lower = strtolower($head);
        foreach (['<?php', '<script', '<!doctype html', '<html', '#!/'] as $needle) {
            if (str_contains($lower, $needle)) { return 'text/html'; }
        }
        return null;
    }
}
