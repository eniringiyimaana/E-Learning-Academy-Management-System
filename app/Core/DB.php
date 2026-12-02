<?php
namespace App\Core;

use PDO;
use PDOException;

/**
 * Single PDO connection factory used by the whole application.
 */
final class DB
{
    private static ?PDO $pdo = null;

    public static function connect(): PDO
    {
        if (self::$pdo instanceof PDO) {
            return self::$pdo;
        }

        $cfg = require ROOT . '/config/database.php';
        $dsn = sprintf(
            'mysql:host=%s;port=%s;dbname=%s;charset=%s',
            $cfg['host'], $cfg['port'], $cfg['dbname'], $cfg['charset']
        );

        try {
            self::$pdo = new PDO($dsn, $cfg['user'], $cfg['pass'], $cfg['options']);
            // Strict mode is useful locally, but some shared hosts restrict
            // session sql_mode changes. A failed SET must not break the app.
            try {
                self::$pdo->exec("SET SESSION sql_mode = 'STRICT_TRANS_TABLES,NO_ZERO_DATE,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO'");
            } catch (PDOException) {
                // Ignore: connection itself succeeded.
            }
        } catch (PDOException $e) {
            $sqlState = $e->getCode() ? ' (SQLSTATE ' . $e->getCode() . ')' : '';
            $message = config('app.debug', false)
                ? $e->getMessage()
                : 'Database connection failed' . $sqlState . '. Check config/database.php.';
            throw new PDOException($message, (int) $e->getCode());
        }

        return self::$pdo;
    }

    public static function query(string $sql, array $params = []): \PDOStatement
    {
        $stmt = self::connect()->prepare($sql);
        $stmt->execute($params);
        return $stmt;
    }

    public static function all(string $sql, array $params = []): array
    {
        return self::query($sql, $params)->fetchAll();
    }

    public static function one(string $sql, array $params = []): ?array
    {
        $row = self::query($sql, $params)->fetch();
        return $row === false ? null : $row;
    }

    public static function scalar(string $sql, array $params = []): mixed
    {
        return self::query($sql, $params)->fetchColumn();
    }

    public static function insert(string $sql, array $params = []): string
    {
        self::query($sql, $params);
        return self::connect()->lastInsertId();
    }

    public static function exec(string $sql): int
    {
        return self::connect()->exec($sql);
    }

    public static function begin(): void   { self::connect()->beginTransaction(); }
    public static function commit(): void  { self::connect()->commit(); }
    public static function rollback(): void
    {
        if (self::connect()->inTransaction()) {
            self::connect()->rollBack();
        }
    }
}
