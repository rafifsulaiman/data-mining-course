-- Nama: Rafif Sulaiman Dirvesa
-- NPM: 2306222771
-- Kelas: Data Mining A

-- kalo mau run: psql -U postgres -d musicoset -f "c:\Users\rsula\Documents\Kuliah\DATMIN\Tugas 1\A_Tugas1_2306222771_RafifSulaimanDirvesa.sql"

-- no. 1
SELECT s.song_name, ROUND(a.duration_ms::NUMERIC / 60000, 2) AS duration_in_min, s.popularity
FROM SONGS s
JOIN ACOUSTIC_FEATURES a ON s.song_id = a.song_id
ORDER BY duration_in_min DESC
LIMIT 10;

-- no. 2 
SELECT ar.name, ar.followers
FROM ARTISTS ar
WHERE ar.main_genre = 'pop' AND ar.followers::NUMERIC > 1000000;

-- no. 3
SELECT s.song_name, al.name AS album_name, r.release_date, al.album_type, COUNT(*) OVER() AS total_rows
FROM SONGS s
JOIN TRACKS t ON s.song_id = t.song_id
JOIN ALBUMS al ON t.album_id = al.album_id
JOIN RELEASES r ON al.album_id = r.album_id
WHERE al.album_type = 'compilation';

-- no. 4
SELECT ar.main_genre, COUNT(*) AS song_count, AVG(s.popularity::NUMERIC) AS average_popularity
FROM SONGS s
JOIN TRACKS t ON s.song_id = t.song_id
JOIN RELEASES r ON t.album_id = r.album_id
JOIN ARTISTS ar ON r.artist_id = ar.artist_id
GROUP BY ar.main_genre
HAVING COUNT(*) > 50
ORDER BY average_popularity DESC
LIMIT 5;

-- no. 5
WITH normalized_artists AS (
    SELECT 
        s.song_id,
        af.danceability,
        array_to_string(
            ARRAY(
                SELECT unnest(string_to_array(s.artists, ', '))
                ORDER BY 1
            ), ', '
        ) AS normalized_artists
    FROM SONGS s
    JOIN ACOUSTIC_FEATURES af ON s.song_id = af.song_id
    WHERE s.song_type = 'Collaboration'
)
SELECT normalized_artists AS artists, ROUND(AVG(danceability::NUMERIC), 4) AS average_danceability, COUNT(*) AS song_count
FROM normalized_artists
GROUP BY normalized_artists
ORDER BY song_count DESC, average_danceability DESC
LIMIT 1;

-- no. 6
SELECT ar.name AS artist_name, af.tempo
FROM ARTISTS ar
JOIN SONGS s ON s.artists LIKE '%' || ar.artist_id || '%'
JOIN ACOUSTIC_FEATURES af ON s.song_id = af.song_id
WHERE ar.artist_type = 'rapper'
ORDER BY af.tempo::NUMERIC ASC
LIMIT 1;

-- no. 7
SELECT 
    ar.name AS artist_name, 
    al.name AS album_name, 
    CASE 
        WHEN r.release_date ~ '^\d{4}-\d{2}-\d{2}$' THEN SUBSTRING(r.release_date, 1, 4)
        WHEN r.release_date ~ '^\d{4}$' THEN r.release_date
        WHEN r.release_date ~ '^[a-zA-Z]{3}/\d{2}$' THEN 
            CASE 
                WHEN SUBSTRING(r.release_date FROM '/(\d{2})$')::INT BETWEEN 0 AND 26 
                THEN '20' || SUBSTRING(r.release_date FROM '/(\d{2})$')
                ELSE '19' || SUBSTRING(r.release_date FROM '/(\d{2})$')
            END
        ELSE NULL
    END AS release_year,
    LAG(
        CASE 
            WHEN r.release_date ~ '^\d{4}-\d{2}-\d{2}$' THEN SUBSTRING(r.release_date, 1, 4)
            WHEN r.release_date ~ '^\d{4}$' THEN r.release_date
            WHEN r.release_date ~ '^[a-zA-Z]{3}/\d{2}$' THEN 
                CASE 
                    WHEN SUBSTRING(r.release_date FROM '/(\d{2})$')::INT BETWEEN 0 AND 26 
                    THEN '20' || SUBSTRING(r.release_date FROM '/(\d{2})$')
                    ELSE '19' || SUBSTRING(r.release_date FROM '/(\d{2})$')
                END
            ELSE NULL
        END
    ) OVER (PARTITION BY ar.artist_id ORDER BY 
        CASE 
            WHEN r.release_date ~ '^\d{4}-\d{2}-\d{2}$' THEN r.release_date
            WHEN r.release_date ~ '^\d{4}$' THEN r.release_date || '-01-01'
            WHEN r.release_date ~ '^[a-zA-Z]{3}/\d{2}$' THEN 
                CASE 
                    WHEN SUBSTRING(r.release_date FROM '/(\d{2})$')::INT BETWEEN 0 AND 26 
                    THEN '20' || SUBSTRING(r.release_date FROM '/(\d{2})$') || '-01-01'
                    ELSE '19' || SUBSTRING(r.release_date FROM '/(\d{2})$') || '-01-01'
                END
            ELSE NULL
        END
    ) AS previous_release_year,
    (
        CASE 
            WHEN r.release_date ~ '^\d{4}-\d{2}-\d{2}$' THEN SUBSTRING(r.release_date, 1, 4)::INT
            WHEN r.release_date ~ '^\d{4}$' THEN r.release_date::INT
            WHEN r.release_date ~ '^[a-zA-Z]{3}/\d{2}$' THEN 
                CASE 
                    WHEN SUBSTRING(r.release_date FROM '/(\d{2})$')::INT BETWEEN 0 AND 26 
                    THEN ('20' || SUBSTRING(r.release_date FROM '/(\d{2})$'))::INT
                    ELSE ('19' || SUBSTRING(r.release_date FROM '/(\d{2})$'))::INT
                END
            ELSE NULL
        END
        - 
        LAG(
            CASE 
                WHEN r.release_date ~ '^\d{4}-\d{2}-\d{2}$' THEN SUBSTRING(r.release_date, 1, 4)::INT
                WHEN r.release_date ~ '^\d{4}$' THEN r.release_date::INT
                WHEN r.release_date ~ '^[a-zA-Z]{3}/\d{2}$' THEN 
                    CASE 
                        WHEN SUBSTRING(r.release_date FROM '/(\d{2})$')::INT BETWEEN 0 AND 26 
                        THEN ('20' || SUBSTRING(r.release_date FROM '/(\d{2})$'))::INT
                        ELSE ('19' || SUBSTRING(r.release_date FROM '/(\d{2})$'))::INT
                    END
                ELSE NULL
            END
        ) OVER (PARTITION BY ar.artist_id ORDER BY 
            CASE 
                WHEN r.release_date ~ '^\d{4}-\d{2}-\d{2}$' THEN r.release_date
                WHEN r.release_date ~ '^\d{4}$' THEN r.release_date || '-01-01'
                WHEN r.release_date ~ '^[a-zA-Z]{3}/\d{2}$' THEN 
                    CASE 
                        WHEN SUBSTRING(r.release_date FROM '/(\d{2})$')::INT BETWEEN 0 AND 26 
                        THEN '20' || SUBSTRING(r.release_date FROM '/(\d{2})$') || '-01-01'
                        ELSE '19' || SUBSTRING(r.release_date FROM '/(\d{2})$') || '-01-01'
                    END
                ELSE NULL
            END
        )
    ) AS year_difference,
    COUNT(*) OVER() AS album_count
FROM ARTISTS ar
JOIN RELEASES r ON ar.artist_id = r.artist_id
JOIN ALBUMS al ON r.album_id = al.album_id
WHERE 
    r.release_date IS NOT NULL 
    AND r.release_date <> '' 
    AND (
        r.release_date ~ '^\d{4}-\d{2}-\d{2}$'
        OR r.release_date ~ '^\d{4}$'
        OR r.release_date ~ '^[a-zA-Z]{3}/\d{2}$'
    )
ORDER BY ar.name, 
    CASE 
        WHEN r.release_date ~ '^\d{4}-\d{2}-\d{2}$' THEN r.release_date
        WHEN r.release_date ~ '^\d{4}$' THEN r.release_date || '-01-01'
        WHEN r.release_date ~ '^[a-zA-Z]{3}/\d{2}$' THEN 
            CASE 
                WHEN SUBSTRING(r.release_date FROM '/(\d{2})$')::INT BETWEEN 0 AND 26 
                THEN '20' || SUBSTRING(r.release_date FROM '/(\d{2})$') || '-01-01'
                ELSE '19' || SUBSTRING(r.release_date FROM '/(\d{2})$') || '-01-01'
            END
    END DESC;

-- no. 8
SELECT s.song_id, s.song_name, af.tempo::NUMERIC AS tempo, af.loudness::NUMERIC AS loudness,
        ROUND((af.tempo::NUMERIC - AVG(af.tempo::NUMERIC) OVER ()) / NULLIF(STDDEV(af.tempo::NUMERIC) OVER (), 0), 4) AS tempo_z_score,
        ROUND((af.loudness::NUMERIC - AVG(af.loudness::NUMERIC) OVER ()) / NULLIF(STDDEV(af.loudness::NUMERIC) OVER (), 0), 4) AS loudness_z_score,
        COUNT(*) OVER() AS total_rows
FROM SONGS s
JOIN ACOUSTIC_FEATURES af ON s.song_id = af.song_id
WHERE af.tempo IS NOT NULL AND af.tempo <> '' AND af.loudness IS NOT NULL AND af.loudness <> ''
ORDER BY s.song_name;

-- no. 9
SELECT s.song_id, s.song_name, af.valence as valence,
        CASE 
            WHEN af.valence::NUMERIC < 0.33 THEN 'Sad/Gloomy'
            WHEN af.valence::NUMERIC >= 0.33 AND af.valence::NUMERIC < 0.66 THEN 'neutral'
            WHEN af.valence::NUMERIC > 0.66 THEN 'Happy/Cheerful'
        END AS mood_category,
            COUNT(*) OVER() AS total_rows
FROM SONGS s
JOIN ACOUSTIC_FEATURES af ON s.song_id = af.song_id
WHERE af.valence IS NOT NULL AND af.valence <> ''
ORDER BY s.song_name;

-- no.10
WITH stats AS (
    SELECT AVG(af.duration_ms::NUMERIC) AS avg_duration,
        STDDEV(af.duration_ms::NUMERIC) AS stddev_duration
    FROM ACOUSTIC_FEATURES af
)
SELECT s.song_id, s.song_name, af.duration_ms::NUMERIC AS duration_ms, 
        Round(stats.avg_duration + 3 * stats.stddev_duration, 2) AS outlier_threshold,
        COUNT(*) OVER() AS total_rows
FROM SONGS s
JOIN ACOUSTIC_FEATURES af ON s.song_id = af.song_id
CROSS JOIN stats
WHERE af.duration_ms::NUMERIC > (stats.avg_duration + 3 * stats.stddev_duration)
ORDER BY af.duration_ms::NUMERIC DESC;