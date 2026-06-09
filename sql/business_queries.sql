-- ============================================================
-- Spotify Streaming Audit
-- Business Queries
-- ============================================================

-- 1. Candidatas premium por Popularity
SELECT
    title,
    artist,
    top_genre,
    year,
    decade,
    popularity,
    cluster_name,
    artist_has_grammy_record
FROM spotify_grammy
WHERE popularity >= 72
ORDER BY popularity DESC;

-- 2. Rendimiento por década
SELECT
    decade,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    MEDIAN(popularity) AS median_popularity,
    ROUND(100.0 * SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) / COUNT(*), 2) AS premium_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN popularity <= 49 THEN 1 ELSE 0 END) / COUNT(*), 2) AS critical_rate_pct
FROM spotify
GROUP BY decade
ORDER BY decade;

-- 3. Segmentación por cuartiles de Popularity
SELECT
    popularity_quartile,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    MIN(popularity) AS min_popularity,
    MAX(popularity) AS max_popularity
FROM spotify
GROUP BY popularity_quartile
ORDER BY popularity_quartile;

-- 4. Géneros con volumen suficiente
SELECT
    top_genre,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    ROUND(100.0 * SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) / COUNT(*), 2) AS premium_rate_pct
FROM spotify
GROUP BY top_genre
HAVING COUNT(*) >= 20
ORDER BY avg_popularity DESC;

-- 5. Señal Grammy como complemento de negocio
SELECT
    artist_has_grammy_record,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    ROUND(100.0 * SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) / COUNT(*), 2) AS premium_rate_pct
FROM spotify_grammy
GROUP BY artist_has_grammy_record;

-- 6. Perfil de clusters musicales
SELECT
    cluster_name,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    ROUND(100.0 * SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) / COUNT(*), 2) AS premium_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN popularity <= 49 THEN 1 ELSE 0 END) / COUNT(*), 2) AS critical_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN artist_has_grammy_record = 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS grammy_artist_pct
FROM spotify_grammy
GROUP BY cluster_name
ORDER BY avg_popularity DESC;