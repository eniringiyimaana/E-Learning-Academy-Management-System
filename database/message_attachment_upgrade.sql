-- ============================================================================
-- YCBN Career & Leadership Academy — message attachments upgrade
-- Adds display metadata for the already-existing messages.attachment column.
-- Safe to run more than once.
-- ============================================================================

SET @db_name := DATABASE();

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE messages ADD COLUMN attachment_name VARCHAR(255) NULL AFTER attachment',
    'SELECT 1')
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db_name AND TABLE_NAME = 'messages' AND COLUMN_NAME = 'attachment_name'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE messages ADD COLUMN attachment_size INT UNSIGNED NULL AFTER attachment_name',
    'SELECT 1')
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db_name AND TABLE_NAME = 'messages' AND COLUMN_NAME = 'attachment_size'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE messages ADD COLUMN attachment_mime VARCHAR(100) NULL AFTER attachment_size',
    'SELECT 1')
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db_name AND TABLE_NAME = 'messages' AND COLUMN_NAME = 'attachment_mime'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
