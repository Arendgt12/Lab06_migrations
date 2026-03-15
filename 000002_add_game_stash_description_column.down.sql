-- Filename: migrations/000002_add_game_stash_description_column.down.sql
-- This removes the column we just added
ALTER TABLE games DROP COLUMN IF EXISTS description;
