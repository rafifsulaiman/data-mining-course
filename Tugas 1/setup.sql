-- ============================================
-- DATABASE SCHEMA FOR MUSICOSET DATASET
-- Student: Rafif Sulaiman Dirvesa (2306222771)
-- ============================================

-- Drop existing tables if they exist (for clean setup)
DROP TABLE IF EXISTS lyrics CASCADE;
DROP TABLE IF EXISTS acoustic_features CASCADE;
DROP TABLE IF EXISTS song_pop CASCADE;
DROP TABLE IF EXISTS song_chart CASCADE;
DROP TABLE IF EXISTS artist_pop CASCADE;
DROP TABLE IF EXISTS artist_chart CASCADE;
DROP TABLE IF EXISTS album_pop CASCADE;
DROP TABLE IF EXISTS album_chart CASCADE;
DROP TABLE IF EXISTS tracks CASCADE;
DROP TABLE IF EXISTS releases CASCADE;
DROP TABLE IF EXISTS songs CASCADE;
DROP TABLE IF EXISTS albums CASCADE;
DROP TABLE IF EXISTS artists CASCADE;

-- ============================================
-- METADATA TABLES
-- ============================================

-- Artists table
CREATE TABLE artists (
    artist_id TEXT,
    name TEXT,
    followers TEXT,
    popularity TEXT,
    artist_type TEXT,
    main_genre TEXT,
    genres TEXT,
    image_url TEXT
);

-- Albums table
CREATE TABLE albums (
    album_id TEXT,
    name TEXT,
    billboard TEXT,
    artists TEXT,
    popularity TEXT,
    total_tracks TEXT,
    album_type TEXT,
    image_url TEXT
);

-- Songs table
CREATE TABLE songs (
    song_id TEXT,
    song_name TEXT,
    billboard TEXT,
    artists TEXT,
    popularity TEXT,
    explicit TEXT,
    song_type TEXT
);

-- Releases table
CREATE TABLE releases (
    artist_id TEXT,
    album_id TEXT,
    release_date TEXT,
    release_date_precision TEXT
);

-- Tracks table
CREATE TABLE tracks (
    song_id TEXT,
    album_id TEXT,
    track_number TEXT,
    release_date TEXT,
    release_date_precision TEXT
);

-- ============================================
-- POPULARITY TABLES
-- ============================================

-- Album chart
CREATE TABLE album_chart (
    album_id TEXT,
    rank_score TEXT,
    peak_position TEXT,
    weeks_on_chart TEXT,
    week TEXT
);

-- Album popularity
CREATE TABLE album_pop (
    album_id TEXT,
    year_end_score TEXT,
    is_pop TEXT,
    year TEXT
);

-- Artist chart
CREATE TABLE artist_chart (
    artist_id TEXT,
    rank_score TEXT,
    peak_position TEXT,
    weeks_on_chart TEXT,
    week TEXT
);

-- Artist popularity
CREATE TABLE artist_pop (
    artist_id TEXT,
    year_end_score TEXT,
    is_pop TEXT,
    year TEXT
);

-- Song chart
CREATE TABLE song_chart (
    song_id TEXT,
    rank_score TEXT,
    peak_position TEXT,
    weeks_on_chart TEXT,
    week TEXT
);

-- Song popularity
CREATE TABLE song_pop (
    song_id TEXT,
    year_end_score TEXT,
    is_pop TEXT,
    year TEXT
);

-- ============================================
-- SONG FEATURES TABLES
-- ============================================

-- Acoustic features
CREATE TABLE acoustic_features (
    song_id TEXT,
    duration_ms TEXT,
    key TEXT,
    mode TEXT,
    time_signature TEXT,
    acousticness TEXT,
    danceability TEXT,
    energy TEXT,
    instrumentalness TEXT,
    liveness TEXT,
    loudness TEXT,
    speechiness TEXT,
    valence TEXT,
    tempo TEXT
);

-- Lyrics
CREATE TABLE lyrics (
    song_id TEXT,
    lyrics TEXT
);

-- ============================================
-- DATA IMPORT COMMANDS
-- ============================================

\COPY artists FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_metadata/artists.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY albums FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_metadata/albums.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY songs FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_metadata/songs.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY releases FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_metadata/releases.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY tracks FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_metadata/tracks.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY album_chart FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_popularity/album_chart.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY album_pop FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_popularity/album_pop.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY artist_chart FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_popularity/artist_chart.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY artist_pop FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_popularity/artist_pop.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY song_chart FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_popularity/song_chart.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY song_pop FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_popularity/song_pop.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY acoustic_features FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_songfeatures/acoustic_features.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

\COPY lyrics FROM 'c:/Users/rsula/Documents/Kuliah/DATMIN/Tugas 1/musicoset_songfeatures/lyrics.csv' WITH (DELIMITER E'\t', HEADER true, FORMAT text);

-- ============================================
-- VERIFICATION QUERIES
-- ============================================

SELECT 'artists' as table_name, COUNT(*) as row_count FROM artists
UNION ALL
SELECT 'albums', COUNT(*) FROM albums
UNION ALL
SELECT 'songs', COUNT(*) FROM songs
UNION ALL
SELECT 'releases', COUNT(*) FROM releases
UNION ALL
SELECT 'tracks', COUNT(*) FROM tracks
UNION ALL
SELECT 'album_chart', COUNT(*) FROM album_chart
UNION ALL
SELECT 'album_pop', COUNT(*) FROM album_pop
UNION ALL
SELECT 'artist_chart', COUNT(*) FROM artist_chart
UNION ALL
SELECT 'artist_pop', COUNT(*) FROM artist_pop
UNION ALL
SELECT 'song_chart', COUNT(*) FROM song_chart
UNION ALL
SELECT 'song_pop', COUNT(*) FROM song_pop
UNION ALL
SELECT 'acoustic_features', COUNT(*) FROM acoustic_features
UNION ALL
SELECT 'lyrics', COUNT(*) FROM lyrics;

-- ============================================
-- ASSIGNMENT QUERIES START HERE
-- ============================================
-- kalo mau run: psql -U postgres -d musicoset -f "c:\Users\rsula\Documents\Kuliah\DATMIN\Tugas 1\setup.sql"