-- Filename: migrations/000001_create_game_stash_tables.down.sql
-- Drop the table with the Foreign Keys first
DROP TABLE IF EXISTS games;

-- Drop the lookup tables
DROP TABLE IF EXISTS genres;
DROP TABLE IF EXISTS platforms;
