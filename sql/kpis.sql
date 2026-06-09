-- ============================================================
-- Spotify Streaming Audit
-- KPI Queries
-- ============================================================

-- 1. Resumen general del catálogo
SELECT
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    MEDIAN(popularity) AS median_popularity,
    SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) AS premium_songs,
    ROUND(100.0 * SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) / COUNT(*), 2) AS premium_pct,
    SUM(CASE WHEN popularity <= 49 THEN 1 ELSE 0 END) AS critical_songs,
    ROUND(100.0 * SUM(CASE WHEN popularity <= 49 THEN 1 ELSE 0 END) / COUNT(*), 2) AS critical_pct
FROM spotify;

-- 2. Benchmark del cuartil superior
SELECT
    popularity_quartile,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity
FROM spotify
GROUP BY popularity_quartile
ORDER BY popularity_quartile;

-- 3. Géneros prioritarios
SELECT
    top_genre,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    ROUND(100.0 * SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) / COUNT(*), 2) AS premium_rate_pct,
    CASE
        WHEN COUNT(*) >= 20 AND AVG(popularity) >= 65 THEN 'High priority'
        WHEN COUNT(*) >= 20 AND AVG(popularity) >= 60 THEN 'Medium priority'
        ELSE 'Review'
    END AS recommendation
FROM spotify
GROUP BY top_genre
ORDER BY avg_popularity DESC;

-- 4. Comparación Grammy vs No Grammy
SELECT
    artist_has_grammy_record,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    ROUND(100.0 * SUM(CASE WHEN popularity >= 72 THEN 1 ELSE 0 END) / COUNT(*), 2) AS premium_rate_pct
FROM spotify_grammy
GROUP BY artist_has_grammy_record;

-- 5. KPI por cluster musical
SELECT
    cluster_name,
    COUNT(*) AS total_songs,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS catalog_share_pct
FROM spotify_grammy
GROUP BY cluster_name
ORDER BY catalog_share_pct DESC;