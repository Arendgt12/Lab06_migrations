--Filename: migrations/000001_create_game_stash_tables.up.sql
-- 1. Create Platforms Table
CREATE TABLE IF NOT EXISTS platforms (
    id bigserial PRIMARY KEY,
    name text NOT NULL
);

-- 2. Create Genres Table
CREATE TABLE IF NOT EXISTS genres (
    id bigserial PRIMARY KEY,
    name text NOT NULL
);

-- 3. Create Games Table (The main table)
CREATE TABLE IF NOT EXISTS games (
    id bigserial PRIMARY KEY,
    title text NOT NULL,
    platform_id bigint REFERENCES platforms(id),
    genre_id bigint REFERENCES genres(id),
    status text NOT NULL DEFAULT 'Not Started',
    rating integer DEFAULT 0,
    created_at timestamp(0) with time zone NOT NULL DEFAULT NOW(),
    version integer NOT NULL DEFAULT 1
);
