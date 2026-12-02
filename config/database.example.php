<?php
/**
 * Local development database configuration template.
 * Copy this file to config/database.php and adjust the values for your stack.
 * The real config/database.php is intentionally gitignored.
 */
return [
    'host'    => '127.0.0.1',
    'port'    => '3306',
    'dbname'  => 'ycbn_career_academy',
    'user'    => 'root',
    'pass'    => '',
    'charset' => 'utf8mb4',
    'options' => [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
        PDO::ATTR_STRINGIFY_FETCHES  => false,
    ],
];
