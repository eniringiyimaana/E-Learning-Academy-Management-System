<?php
namespace App\Core;

/**
 * Lightweight active-record style base model.
 * Every concrete model declares its table and inherits safe CRUD helpers.
 */
abstract class Model
{
    protected static string $table = '';
    protected static string $primaryKey = 'id';
    protected static bool $timestamps = true;

    public static function table(): string
    {
        return static::$table;
    }

    public static function q(string $sql, array $params = []): \PDOStatement
    {
        return DB::query($sql, $params);
    }

    public static function all(string $where = '1=1', array $params = [], string $order = '', int $limit = 0): array
    {
        $sql = 'SELECT * FROM `' . static::$table . '` WHERE ' . $where;
        if ($order !== '')  { $sql .= ' ORDER BY ' . $order; }
        if ($limit > 0)     { $sql .= ' LIMIT ' . $limit; }
        return DB::all($sql, $params);
    }

    public static function find(mixed $id): ?array
    {
        $sql = 'SELECT * FROM `' . static::$table . '` WHERE `' . static::$primaryKey . '` = ? LIMIT 1';
        return DB::one($sql, [$id]);
    }

    public static function first(string $where = '1=1', array $params = [], string $order = ''): ?array
    {
        $sql = 'SELECT * FROM `' . static::$table . '` WHERE ' . $where;
        if ($order !== '') { $sql .= ' ORDER BY ' . $order; }
        $sql .= ' LIMIT 1';
        return DB::one($sql, $params);
    }

    public static function count(string $where = '1=1', array $params = []): int
    {
        return (int) DB::scalar('SELECT COUNT(*) FROM `' . static::$table . '` WHERE ' . $where, $params);
   

    }

    public static function create(array $data): string
    {
        if (static::$timestamps) {
            $now = date('Y-m-d H:i:s');
            $data['created_at'] ??= $now;
            $data['updated_at'] ??= $now;
        }
        $cols = array_keys($data);
        $sql = 'INSERT INTO `' . static::$table . '` (`' . implode('`,`', $cols) . '`) VALUES (' . implode(',', array_fill(0, count($cols), '?')) . ')';
        return DB::insert($sql, array_values($data));
    }

    public static function update(mixed $id, array $data): bool
    {
        if (!$data) { return false; }
        if (static::$timestamps) { $data['updated_at'] = date('Y-m-d H:i:s'); }
        $cols = array_keys($data);
        $set  = implode(',', array_map(fn ($c) => '`' . $c . '` = ?', $cols));
        $params = array_values($data);
        $params[] = $id;
        $sql = 'UPDATE `' . static::$table . '` SET ' . $set . ' WHERE `' . static::$primaryKey . '` = ?';
        return DB::query($sql, $params)->rowCount() >= 0;
    }

    public static function delete(mixed $id): bool
    {
        $sql = 'DELETE FROM `' . static::$table . '` WHERE `' . static::$primaryKey . '` = ?';
        return DB::query($sql, [$id])->rowCount() > 0;
    }

    /** Safe whitelist for ORDER BY coming from user input. */
    public static function safeOrder(string $input, array $allowed, string $default = 'id DESC'): string
    {
        return in_array($input, $allowed, true) ? $input : $default;
    }
}
