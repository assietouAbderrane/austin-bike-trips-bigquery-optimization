# Austin Bikeshare Dataset

## 1. Data Source

The project uses the public Austin Bikeshare dataset available through Google BigQuery.

**Full table name:**
`bigquery-public-data.austin_bikeshare.bikeshare_trips`

**Platform:** Google BigQuery  
**Dataset:** Austin Bikeshare  
**Table:** bikeshare_trips

## 2. Dataset Description

The dataset contains information about bicycle trips in Austin, Texas.

It includes information about trip identifiers, bicycle types, subscriber categories, starting times, stations, and trip durations.

## 3. Dataset Structure

The table contains 10 columns:

| Column | Data Type | Description |
|---|---|---|
| trip_id | STRING | Unique trip identifier |
| subscriber_type | STRING | Subscriber category |
| bike_id | STRING | Bicycle identifier |
| bike_type | STRING | Bicycle type |
| start_time | TIMESTAMP | Trip starting date and time |
| start_station_id | INT64 | Starting station identifier |
| start_station_name | STRING | Starting station name |
| end_station_id | STRING | Destination station identifier |
| end_station_name | STRING | Destination station name |
| duration_minutes | FLOAT64 | Trip duration in minutes |

## 4. Initial Observations

- The dataset contains information about bicycle trips.
- The `start_time` column uses the TIMESTAMP data type, making it suitable for temporal analysis.
- The `duration_minutes` column allows us to study trip durations.
- The station columns allow us to identify popular starting and destination stations.
- No `end_time` column is present in the inspected table structure.

## 5. Project Relevance

This dataset is suitable for the project because it allows us to:

- Identify bicycle usage patterns.
- Analyze the number of trips by hour.
- Identify peak usage periods.
- Organize data by date.
- Study query optimization using BigQuery partitioning.

## 6. Collection Method

The data is accessed directly through Google BigQuery using SQL queries. No local download of the complete dataset is required.
## 7. Dataset Statistics

The initial exploration returned the following results:

| Metric | Result |
|---|---|
| Total number of trips | 2,916,659 |
| First recorded trip | 2013-12-12 16:48:46 UTC |
| Last recorded trip | 2026-08-31 23:52:00 UTC |
| Total columns | 10 |

The dataset covers approximately 12 years and 8 months of bicycle trips.

These statistics demonstrate that the dataset contains a substantial volume of information suitable for analysis and query optimization.

## 8. Data Quality Analysis

A data quality check was performed to identify missing values in the most important columns.

The following SQL query was executed:

```sql
SELECT
    COUNT(*) AS total_rows,
    COUNTIF(trip_id IS NULL) AS missing_trip_id,
    COUNTIF(start_time IS NULL) AS missing_start_time,
    COUNTIF(duration_minutes IS NULL) AS missing_duration,
    COUNTIF(start_station_name IS NULL) AS missing_start_station,
    COUNTIF(end_station_name IS NULL) AS missing_end_station
FROM `bigquery-public-data.austin_bikeshare.bikeshare_trips`;
```

### Results

| Metric | Result |
|---|---:|
| Total rows | 2,916,659 |
| Missing trip IDs | 0 |
| Missing start times | 0 |
| Missing durations | 0 |
| Missing start stations | 0 |
| Missing end stations | 0 |

### Interpretation

The analysis shows that no missing values were found in the five selected columns.

This indicates that the main fields required for the project's temporal and trip analysis are complete.

These results provide a useful starting point for the next stages of the project.