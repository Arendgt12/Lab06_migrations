-- Filename: migrations/000002_add_game_stash_description_column.up.sql
ALTER TABLE games ADD COLUMN description text; 
-- 'STRINGY' is not a real PostgreSQL type, so this will fail.
