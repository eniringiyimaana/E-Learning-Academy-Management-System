<?php
namespace App\Core;

/**
 * Small but practical validation engine used across all forms.
 * Rules: required|email|numeric|integer|min:N|max:N|match:field|in:a,b|date|unique:table,column[,exceptId]|file:ext1,ext2
 */
final class Validator
{
    public static function make(array $data, array $rules): array
    {
        $errors = [];
        $values = [];

        foreach ($rules as $field => $ruleString) {
            $value = $data[$field] ?? '';
            $value = is_string($value) ? trim($value) : $value;
            $values[$field] = $value;
            $label = ucwords(str_replace('_', ' ', $field));

            foreach (explode('|', $ruleString) as $rule) {
                if ($rule === '') { continue; }
                [$name, $arg] = array_pad(explode(':', $rule, 2), 2, '');

                switch ($name) {
                    case 'required':
                        if ($value === '' || $value === null || $value === []) {
                            $errors[$field] = "{$label} is required.";
                        }
                        break;
                    case 'email':
                        if ($value !== '' && !filter_var($value, FILTER_VALIDATE_EMAIL)) {
                            $errors[$field] = "Enter a valid email address.";
                        }
                        break;
                    case 'numeric':
                        if ($value !== '' && !is_numeric($value)) {
                            $errors[$field] = "{$label} must be a number.";
                        }
                        break;
                    case 'integer':
                        if ($value !== '' && filter_var($value, FILTER_VALIDATE_INT) === false) {
                            $errors[$field] = "{$label} must be a whole number.";
                        }
                        break;
                    case 'min':
                        if ($value !== '' && mb_strlen((string) $value) < (int) $arg) {
                            $errors[$field] = "{$label} must be at least {$arg} characters.";
                        }
                        break;
                    case 'max':
                        if (mb_strlen((string) $value) > (int) $arg) {
                            $errors[$field] = "{$label} must not exceed {$arg} characters.";
                        }
                        break;
                    case 'match':
                        if ($value !== ($data[$arg] ?? null)) {
                            $errors[$field] = "{$label} does not match.";
                        }
                        break;
                    case 'in':
                        if (!in_array((string) $value, explode(',', $arg), true)) {
                            $errors[$field] = "Choose a valid {$label}.";
                        }
                        break;
                    case 'date':
                        if ($value !== '' && !strtotime((string) $value)) {
                            $errors[$field] = "Enter a valid date.";
                        }
                        break;
                    case 'unique':
                        [$table, $column, $except] = array_pad(explode(',', $arg), 3, '');
                        if ($value !== '') {
                            $sql = "SELECT COUNT(*) FROM `{$table}` WHERE `{$column}` = ?" . ($except ? " AND id != ?" : '');
                            $params = $except ? [$value, $except] : [$value];
                            if ((int) DB::scalar($sql, $params) > 0) {
                                $errors[$field] = "This {$label} is already in use.";
                            }
                        }
                        break;
                }
            }
        }
        return ['errors' => $errors, 'values' => $values];
    }
}
