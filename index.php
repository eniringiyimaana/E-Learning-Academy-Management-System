<?php
/**
 * Root front controller.
 *
 * Serving the application from here (instead of redirecting to /public/)
 * keeps link URLs clean and avoids an extra hop on hosts whose proxy does
 * not handle the redirect well. Assets still live under /public/assets and
 * the real front controller remains public/index.php.
 */
require __DIR__ . '/public/index.php';
