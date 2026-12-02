<?php
/**
 * InfinityFree deployment template.
 * Copy this file over config/database.php on the server, then replace every
 * placeholder with the exact values shown in InfinityFree > MySQL Databases.
 * The MySQL hostname is NOT localhost — it is usually sqlNNN.infinityfree.com.
 */
return [
    'host'    => 'sql123.infinityfree.com',
    'port'    => '3306',
    'dbname'  => 'if0_XXXXXXX_ycbn_academy',
    'user'    => 'if0_XXXXXXX',
    'pass'    => 'REPLACE_WITH_DATABASE_PASSWORD',
    'charset' => 'utf8mb4',
    'options' => [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
        PDO::ATTR_STRINGIFY_FETCHES  => false,
    ],
];
