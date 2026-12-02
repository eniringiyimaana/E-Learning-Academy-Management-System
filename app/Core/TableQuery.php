<?php
namespace App\Core;

/**
 * Shared search + server-side pagination helpers for data tables.
 */
final class TableQuery
{
    /**
     * Build a parameterised LIKE clause for a set of real SQL columns.
     *
     * @return array{0: string, 1: array<int, string>}
     */
    public static function search(array $columns, string $term, string $prefix = ' AND '): array
    {
        $term = trim($term);
        $columns = array_values(array_filter($columns, 'is_string'));
        if ($term === '' || $columns === []) {
            return ['', []];
        }
        $parts = [];
        foreach ($columns as $column) {
            $parts[] = $column . ' LIKE ?';
        }
        $like = '%' . str_replace(['%', '_'], ['\\%', '\\_'], $term) . '%';
        return [$prefix . '(' . implode(' OR ', $parts) . ')', array_fill(0, count($columns), $like)];
    }

    /** Find the last top-level occurrence of a clause, ignoring subqueries. */
    private static function topLevelClause(string $sql, string $clause): int|false
    {
        $needle = ' ' . strtoupper($clause) . ' ';
        $length = strlen($needle);
        $sqlLength = strlen($sql);
        $depth = 0;
        $found = false;
        for ($i = 0; $i <= $sqlLength - $length; $i++) {
            $char = $sql[$i];
            if ($char === '(') { $depth++; continue; }
            if ($char === ')') { $depth--; continue; }
            if ($depth === 0 && strtoupper(substr($sql, $i, $length)) === $needle) { $found = $i; }
        }
        return $found;
    }

    /**
     * Append search/select filters before an ORDER BY clause.
     *
     * @param array<string, array{column: string, type?: string}> $selectFilters
     */
    public static function where(string $sql, array $params, array $searchColumns, array $selectFilters = [], string $searchParam = 'q'): array
    {
        $conditions = [];
        [$likeClause, $likeParams] = self::search($searchColumns, query_value($searchParam), '');
        if ($likeClause !== '') { $conditions[] = $likeClause; $params = array_merge($params, $likeParams); }

        foreach ($selectFilters as $key => $definition) {
            $value = query_value($key);
            if ($value === '' || $value === '0') { continue; }
            $conditions[] = $definition['column'] . '=?';
            $params[] = ($definition['type'] ?? 'int') === 'int' ? (int) $value : $value;
        }
        if ($conditions === []) { return [$sql, $params]; }

        $orderPos = self::topLevelClause($sql, 'ORDER BY');
        $searchArea = $orderPos === false ? $sql : substr($sql, 0, $orderPos);
        $prefix = self::topLevelClause($searchArea, 'WHERE') === false ? ' WHERE ' : ' AND ';
        $extra = $prefix . implode(' AND ', $conditions);

        if ($orderPos === false) { return [$sql . $extra, $params]; }
        return [substr($sql, 0, $orderPos) . $extra . substr($sql, $orderPos), $params];
    }

    /** Split a SELECT list on commas that are not inside parentheses or quotes. */
    private static function splitSelectList(string $list): array
    {
        $items = [];
        $current = '';
        $depth = 0;
        $quote = '';
        $length = strlen($list);
        for ($i = 0; $i < $length; $i++) {
            $char = $list[$i];
            if ($quote !== '') {
                $current .= $char;
                if ($char === '\\' && $i + 1 < $length) { $current .= $list[++$i]; continue; }
                if ($char === $quote) { $quote = ''; }
                continue;
            }
            if ($char === "'" || $char === '"' || $char === '`') { $quote = $char; $current .= $char; continue; }
            if ($char === '(') { $depth++; $current .= $char; continue; }
            if ($char === ')') { $depth--; $current .= $char; continue; }
            if ($char === ',' && $depth === 0) { $items[] = $current; $current = ''; continue; }
            $current .= $char;
        }
        $items[] = $current;
        return $items;
    }

    /**
     * Build a COUNT-safe SELECT: one marker column plus any original select
     * expressions that contain placeholders. This keeps the parameter count
     * identical to the data query while avoiding duplicate column aliases in
     * the derived table (for example `u.id, ip.*`).
     */
    private static function countSelect(string $sql): string
    {
        $sql = ltrim($sql);
        if (stripos($sql, 'SELECT') !== 0) { return $sql; }

        $depth = 0;
        $quote = '';
        $fromPos = false;
        $length = strlen($sql);
        for ($i = 6; $i < $length - 4; $i++) {
            $char = $sql[$i];
            if ($quote !== '') {
                if ($char === '\\') { $i++; continue; }
                if ($char === $quote) { $quote = ''; }
                continue;
            }
            if ($char === "'" || $char === '"' || $char === '`') { $quote = $char; continue; }
            if ($char === '(') { $depth++; continue; }
            if ($char === ')') { $depth--; continue; }
            if ($depth === 0 && ctype_space($char)
                && strtolower(substr($sql, $i + 1, 4)) === 'from'
                && ctype_space($sql[$i + 5] ?? ' ')) {
                $fromPos = $i;
                break;
            }
        }
        if ($fromPos === false) { return $sql; }

        $list = trim(substr($sql, 6, $fromPos - 6));
        if (preg_match('/^DISTINCT\b/i', $list)) { $list = trim(preg_replace('/^DISTINCT\b/i', '', $list)); }
        $columns = ['1 AS __count_marker'];
        $index = 0;
        foreach (self::splitSelectList($list) as $item) {
            $item = trim($item);
            if ($item !== '' && str_contains($item, '?')) {
                // Replace the original alias (if any) with a unique one so the
                // expression can be wrapped without invalid `... AS x) AS y`.
                $item = preg_replace('/\s+AS\s+`?[A-Za-z_][A-Za-z0-9_]*`?\s*$/i', '', $item) ?? $item;
                $columns[] = '(' . trim($item) . ') AS __count_sub' . $index++;
            }
        }
        return 'SELECT ' . implode(', ', $columns) . substr($sql, $fromPos);
    }

    /**
     * Run a list query with a COUNT and LIMIT/OFFSET.
     *
     * The incoming $sql must already contain its WHERE and ORDER BY clauses
     * but must NOT contain a LIMIT clause. Page numbers are clamped to the
     * available range so stale bookmarked links never show empty pages.
     *
     * @return array{
     *   rows: array, total: int, page: int, pages: int, per_page: int,
     *   from: int, to: int, param: string
     * }
     */
    public static function paginate(string $sql, array $params = [], array $options = []): array
    {
        $perPage = (int) ($options['per_page'] ?? config('app.tables.per_page', 15));
        $perPage = max(1, min(100, $perPage));

        $param = preg_replace('/[^a-zA-Z0-9_]/', '', (string) ($options['param'] ?? 'page')) ?: 'page';
        $requested = max(1, (int) ($_GET[$param] ?? 1));

        $total = (int) DB::scalar('SELECT COUNT(*) FROM (' . self::countSelect($sql) . ') AS __table_count', $params);

        $pages = max(1, (int) ceil($total / $perPage));
        $page = min($requested, $pages);
        $offset = ($page - 1) * $perPage;

        // Integers are cast before interpolation; no user input reaches the SQL.
        $rows = DB::all($sql . ' LIMIT ' . $offset . ', ' . $perPage, $params);

        return [
            'rows'     => $rows,
            'total'    => $total,
            'page'     => $page,
            'pages'    => $pages,
            'per_page' => $perPage,
            'from'     => $total > 0 ? $offset + 1 : 0,
            'to'       => min($offset + $perPage, $total),
            'param'    => $param,
        ];
    }
}
