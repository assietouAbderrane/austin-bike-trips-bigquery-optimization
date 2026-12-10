
-- ============================================
-- PROJECT: Austin Bike Trips Analysis
-- MEMBER 2: Analyse des trajets
-- ============================================

-- QUERY 1: Nombre de trajets par heure

CREATE OR REPLACE TABLE
`austin-bike-analysis-517318.austin_analysis.peak_hours`
AS
SELECT
    EXTRACT(
        HOUR FROM start_time AT TIME ZONE 'America/Chicago'
    ) AS heure,
    COUNT(*) AS nombre_trajets
FROM
    `bigquery-public-data.austin_bikeshare.bikeshare_trips`
GROUP BY
    heure
ORDER BY
    heure;


-- QUERY 2: Nombre de trajets par periode

CREATE OR REPLACE TABLE
`austin-bike-analysis-517318.austin_analysis.daily_periods`
AS
SELECT
    CASE
        WHEN heure BETWEEN 0 AND 5 THEN 'Nuit'
        WHEN heure BETWEEN 6 AND 11 THEN 'Matin'
        WHEN heure BETWEEN 12 AND 17 THEN 'Apres-midi'
        ELSE 'Soir'
    END AS periode,
    SUM(nombre_trajets) AS total_trajets
FROM
    `austin-bike-analysis-517318.austin_analysis.peak_hours`
GROUP BY
    periode
ORDER BY
    total_trajets DESC;


