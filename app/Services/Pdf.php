<?php
namespace App\Services;

/**
 * Dependency-free PDF generator used for certificates, receipts and reports.
 * Supports text, rules, rectangles and landscape A4 — enough for printable documents.
 */
final class Pdf
{
    private array $pages = [];
    private string $content = '';
    private float $width;
    private float $height;
    private string $title = 'Document';

    public function __construct(bool $landscape = false)
    {
        $this->width  = $landscape ? 841.89 : 595.28;
        $this->height = $landscape ? 595.28 : 841.89;
    }

    public function setTitle(string $title): void { $this->title = $title; }

    public function addPage(): void
    {
        if ($this->content !== '') { $this->pages[] = $this->content; }
        $this->content = '';
    }

    private function color(array $rgb): string
    {
        return sprintf('%.3f %.3f %.3f rg', ($rgb[0] ?? 0) / 255, ($rgb[1] ?? 0) / 255, ($rgb[2] ?? 0) / 255);
    }

    private function escape(string $text): string
    {
        $text = mb_convert_encoding($text, 'ISO-8859-1', 'UTF-8');
        return str_replace(['\\', '(', ')', "\r", "\n"], ['\\\\', '\(', '\)', '', ' '], $text);
    }

    public function text(
        float $x,
        float $y,
        string $text,
        float $size = 11,
        array $color = [30, 41, 59],
        string $font = 'F1',
        string $align = 'left'
    ): void {
        $text = $this->escape($text);
        if ($align === 'center') {
            $x -= $this->measure($text, $size) / 2;
        } elseif ($align === 'right') {
            $x -= $this->measure($text, $size);
        }
        $this->content .= "BT {$this->color($color)} /{$font} {$size} Tf {$x} {$y} Td ({$text}) Tj ET\n";
    }

    public function measure(string $text, float $size): float
    {
        return mb_strlen($text) * $size * 0.52;
    }

    public function line(float $x1, float $y1, float $x2, float $y2, array $color = [200, 210, 225], float $width = 1): void
    {
        $c = $this->color($color);
        $this->content .= "q {$c} {$width} w {$x1} {$y1} m {$x2} {$y2} l S Q\n";
    }

    public function rect(float $x, float $y, float $w, float $h, ?array $fill = null, ?array $stroke = null): void
    {
        $this->content .= 'q ';
        if ($fill)   { $this->content .= $this->color($fill) . " {$x} {$y} {$w} {$h} re f\n"; }
        if ($stroke) { $this->content .= $this->color($stroke) . " {$x} {$y} {$w} {$h} re S\n"; }
        $this->content .= "Q\n";
    }

    public function bytes(): string
    {
        // Build a local copy so repeated calls always return identical bytes.
        // Mutating $this->pages here made download() send more data than its
        // Content-Length header declared, which truncated the PDF in browsers.
        $pages = $this->pages;
        if ($this->content !== '') { $pages[] = $this->content; }
        $objects = [];
        $objects[1] = '<< /Type /Catalog /Pages 2 0 R >>';
        $objects[2] = '<< /Type /Pages /Count ' . count($pages) . ' /Kids [] >>';
        $objects[3] = '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>';
        $objects[4] = '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>';
        $objects[5] = '<< /Type /Font /Subtype /Type1 /BaseFont /Courier /Encoding /WinAnsiEncoding >>';

        $kids = [];
        foreach ($pages as $page) {
            $streamId = count($objects) + 1;
            $objects[$streamId] = '<< /Length ' . strlen($page) . " >>\nstream\n" . $page . "endstream";
            $pageId = count($objects) + 1;
            $objects[$pageId] = '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 '
                . $this->width . ' ' . $this->height . '] /Resources << /Font << /F1 3 0 R /F2 4 0 R /F3 5 0 R >> >> /Contents '
                . $streamId . " 0 R >>";
            $kids[] = $pageId . ' 0 R';
        }
        $objects[2] = '<< /Type /Pages /Count ' . count($pages) . ' /Kids [' . implode(' ', $kids) . '] >>';

        $pdf = "%PDF-1.4\n%\xE2\xE3\xCF\xD3\n";
        $offsets = [0];
        for ($i = 1; $i <= count($objects); $i++) {
            $offsets[$i] = strlen($pdf);
            $pdf .= $i . " 0 obj\n" . $objects[$i] . "\nendobj\n";
        }
        $xref = strlen($pdf);
        $pdf .= "xref\n0 " . (count($objects) + 1) . "\n0000000000 65535 f \n";
        for ($i = 1; $i <= count($objects); $i++) {
            $pdf .= sprintf("%010d 00000 n \n", $offsets[$i]);
        }
        $pdf .= 'trailer << /Size ' . (count($objects) + 1) . " /Root 1 0 R >>\nstartxref\n{$xref}\n%%EOF";
        return $pdf;
    }

    public function save(string $path): void
    {
        file_put_contents($path, $this->bytes());
    }

    public function download(string $fileName): never
    {
        if (!str_ends_with(strtolower($fileName), '.pdf')) { $fileName .= '.pdf'; }
        $pdf = $this->bytes();
        while (ob_get_level()) { ob_end_clean(); }
        header('Content-Type: application/pdf');
        header('Content-Disposition: attachment; filename="' . $fileName . '"');
        header('Cache-Control: no-store, no-cache, must-revalidate');
        header('Content-Length: ' . strlen($pdf));
        echo $pdf;
        exit;
    }
}
