<?php
/** Front controller — all application traffic passes through here. */
require dirname(__DIR__) . '/bootstrap.php';

\App\Core\Router::dispatch(require ROOT . '/app/routes.php');
