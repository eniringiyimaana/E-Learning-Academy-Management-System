<?php
namespace App\Core;

/** Safe local file upload handler. */
final class Upload
{
    /**
     * @return string|null Relative path stored in DB, e.g. "uploads/materials/abc.pdf"
     */
    public static function file(
        array $file,
        string $folder,
        array $allowedExtensions,
        ?int $maxSize = null,
        bool $required = false
    ): ?string {
        if (!isset($file['error']) || is_array($file['error'])) { return null; }
        if ($file['error'] === UPLOAD_ERR_NO_FILE) {
            if ($required) { throw new \RuntimeException('A file is required.'); }
            return null;
        }
        if ($file['error'] !== UPLOAD_ERR_OK) {
            throw new \RuntimeException('Upload failed with error code ' . $file['error'] . '.');
        }

        $maxSize ??= (int) config('app.uploads.max_size', 15 * 1024 * 1024);
        if ($file['size'] > $maxSize) {
            throw new \RuntimeException('The file is too large. Maximum size is ' . round($maxSize / 1048576, 1) . ' MB.');
        }
        if (!is_uploaded_file($file['tmp_name'])) {
            throw new \RuntimeException('Invalid upload request.');
        }

        $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        if (!in_array($ext, $allowedExtensions, true)) {
            throw new \RuntimeException('File type .' . $ext . ' is not allowed.');
        }

        $mime = self::detectMime($file['tmp_name']);
        $badMimes = ['text/html', 'application/x-php', 'application/x-httpd-php', 'text/x-php'];
        if ($mime !== null && in_array($mime, $badMimes, true)) {
            throw new \RuntimeException('This file type is not permitted for security reasons.');
        }

        $dir = ROOT . '/public/uploads/' . trim($folder, '/');
        if (!is_dir($dir)) { mkdir($dir, 0775, true); }
        $name = safe_file_name($file['name']);
        if (!move_uploaded_file($file['tmp_name'], $dir . '/' . $name)) {
            throw new \RuntimeException('Could not save the uploaded file.');
        }
        @chmod($dir . '/' . $name, 0644);
        return 'uploads/' . trim($folder, '/') . '/' . $name;
    }

    /**
     * Identify the upload type. Falls back to a signature check on servers
     * where the PHP fileinfo extension is not enabled.
     */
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
        $signatures = [
            '%pdf' => 'application/pdf',
            "\x89png\r\n\x1a\n" => 'image/png',
            "\xff\xd8\xff" => 'image/jpeg',
            'gif87a' => 'image/gif',
            'gif89a' => 'image/gif',
            'riff' => 'image/webp',
            'pk' => 'application/zip',
            "\xd0\xcf\x11\xe0" => 'application/msword',
        ];
        foreach ($signatures as $prefix => $mime) {
            if (str_starts_with($lower, $prefix)) { return $mime; }
        }
        return null;
    }

    public static function delete(?string $path): void
    {
        if (!$path) { return; }
        $full = ROOT . '/public/' . ltrim($path, '/');
        if (is_file($full) && str_starts_with(realpath($full) ?: '', realpath(ROOT . '/public') ?: '')) {
            @unlink($full);
        }
    }
}
