-- ============================================
-- PROJECT: Austin Bike Trips Analysis
-- MEMBER 1: Data Collection and Exploration
-- ============================================

-- QUERY 1: Display the first 10 records
SELECT *
FROM `bigquery-public-data.austin_bikeshare.bikeshare_trips`
LIMIT 10;


-- QUERY 2: Explore table structure
SELECT
    column_name,
    data_type
FROM `bigquery-public-data.austin_bikeshare.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name = 'bikeshare_trips'
ORDER BY ordinal_position;


-- QUERY 3: Count total trips
SELECT
    COUNT(*) AS total_trips
FROM `bigquery-public-data.austin_bikeshare.bikeshare_trips`;


-- QUERY 4: Identify the date range
SELECT
    MIN(start_time) AS first_trip,
    MAX(start_time) AS last_trip,
    COUNT(*) AS total_trips
FROM `bigquery-public-data.austin_bikeshare.bikeshare_trips`;

-- QUERY 5: Check missing values and data quality
SELECT
    COUNT(*) AS total_rows,
    COUNTIF(trip_id IS NULL) AS missing_trip_id,
    COUNTIF(start_time IS NULL) AS missing_start_time,
    COUNTIF(duration_minutes IS NULL) AS missing_duration,
    COUNTIF(start_station_name IS NULL) AS missing_start_station,
    COUNTIF(end_station_name IS NULL) AS missing_end_station
FROM `bigquery-public-data.austin_bikeshare.bikeshare_trips`;