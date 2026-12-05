
CREATE DATABASE IF NOT EXISTS earthquake_db;

USE earthquake_db;

CREATE TABLE IF NOT EXISTS earthquakes (
    event_id VARCHAR(50) NOT NULL PRIMARY KEY,
    magnitude FLOAT NOT NULL DEFAULT 0,
    place VARCHAR(255),
    time_utc DATETIME,
    updated_utc DATETIME,
    felt FLOAT DEFAULT 0,
    cdi FLOAT DEFAULT 0,
    mmi FLOAT DEFAULT 0,
    alert VARCHAR(20) NOT NULL DEFAULT 'none',
    status VARCHAR(30),
    tsunami TINYINT NOT NULL DEFAULT 0,
    significance INT,
    network VARCHAR(20),
    num_stations INT DEFAULT 0,
    distance_deg FLOAT DEFAULT 0,
    rms FLOAT DEFAULT 0,
    azimuthal_gap FLOAT DEFAULT 0,
    magnitude_type VARCHAR(20),
    event_type VARCHAR(50),
    longitude DOUBLE,
    latitude DOUBLE,
    depth_km FLOAT,
    magnitude_category VARCHAR(20)
);


-- Confirm the active database
SELECT DATABASE();

-- Inspect the table structure
DESCRIBE earthquakes;

-- Confirm the table exists
SHOW TABLES;

-- Check the initial row count
SELECT COUNT(*) AS total_rows
FROM earthquakes;



-- 1. Total loaded records
SELECT COUNT(*) AS total_rows
FROM earthquakes;

-- 2. Check missing values in critical columns
SELECT
    SUM(event_id IS NULL) AS missing_event_ids,
    SUM(magnitude IS NULL) AS missing_magnitudes
FROM earthquakes;

-- 3. Preview 10 earthquake records
SELECT
    event_id,
    magnitude,
    magnitude_category,
    place,
    time_utc
FROM earthquakes
LIMIT 10;

-- 4. Count earthquakes by magnitude category
SELECT
    magnitude_category,
    COUNT(*) AS event_count
FROM earthquakes
GROUP BY magnitude_category
ORDER BY event_count DESC;

-- 5. Check for duplicate event IDs
SELECT event_id, COUNT(*) AS occurrences
FROM earthquakes
GROUP BY event_id
HAVING COUNT(*) > 1;

SELECT
    COALESCE(magnitude_category, 'NULL') AS category,
    COUNT(*) AS event_count
FROM earthquakes
GROUP BY magnitude_category
ORDER BY event_count DESC;