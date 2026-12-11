-- =============================================================
-- CityPulse SQL practice dataset (SQLite)
-- Bengaluru air quality: 4 stations x 14 days (1-14 Dec 2026)
--
-- NOTE: These are SAMPLE values shaped like the Open-Meteo
-- Air Quality API (pm2_5, pm10, nitrogen_dioxide, us_aqi),
-- generated for practice. They are NOT real measurements.
--
-- Run:  sqlite3 citypulse.db < citypulse.sql
-- Safe to re-run: it drops and recreates both tables.
-- =============================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS readings;
DROP TABLE IF EXISTS stations;

-- One row per monitoring station
CREATE TABLE stations (
    station_id   TEXT PRIMARY KEY,          -- e.g. 'BLR01'
    station_name TEXT NOT NULL,             -- area name
    zone         TEXT NOT NULL,             -- 'North' / 'South'
    area_type    TEXT NOT NULL
                 CHECK (area_type IN ('traffic', 'industrial', 'residential'))
);

-- One row per station per day (daily average of hourly API values)
CREATE TABLE readings (
    reading_id   INTEGER PRIMARY KEY,       -- auto-numbered by SQLite
    station_id   TEXT NOT NULL REFERENCES stations(station_id),
    reading_date TEXT NOT NULL,             -- 'YYYY-MM-DD'
    pm2_5        REAL,                      -- µg/m³ (NULL = sensor offline)
    pm10         REAL,                      -- µg/m³
    no2          REAL,                      -- µg/m³ (nitrogen dioxide)
    us_aqi       INTEGER,                   -- US AQI from PM2.5 (NULL if pm2_5 is NULL)
    UNIQUE (station_id, reading_date)       -- no duplicate day per station
);

INSERT INTO stations (station_id, station_name, zone, area_type) VALUES
('BLR01', 'Silk Board', 'South', 'traffic'),
('BLR02', 'Peenya', 'North', 'industrial'),
('BLR03', 'Jayanagar', 'South', 'residential'),
('BLR04', 'Hebbal', 'North', 'traffic');

-- BLR01
INSERT INTO readings (station_id, reading_date, pm2_5, pm10, no2, us_aqi) VALUES
('BLR01', '2026-12-01', 60.0, 102.5, 34.7, 154),
('BLR01', '2026-12-02', 54.7, 105.1, 33.9, 148),
('BLR01', '2026-12-03', 64.7, 111.7, 38.4, 157),
('BLR01', '2026-12-04', 53.2, 93.9, 32.0, 145),
('BLR01', '2026-12-05', 44.8, 78.8, 27.8, 124),
('BLR01', '2026-12-06', 52.6, 92.9, 32.1, 143),
('BLR01', '2026-12-07', 65.9, 112.2, 41.4, 158),
('BLR01', '2026-12-08', 65.0, 117.1, 36.9, 158),
('BLR01', '2026-12-09', 69.2, 124.6, 39.1, 161),
('BLR01', '2026-12-10', 79.8, 155.9, 48.5, 168),
('BLR01', '2026-12-11', 68.3, 131.1, 41.2, 160),
('BLR01', '2026-12-12', 62.2, 112.8, 37.6, 156),
('BLR01', '2026-12-13', 60.8, 114.6, 38.7, 155),
('BLR01', '2026-12-14', 66.9, 127.9, 37.4, 159);

-- BLR02
INSERT INTO readings (station_id, reading_date, pm2_5, pm10, no2, us_aqi) VALUES
('BLR02', '2026-12-01', 48.2, 86.1, 16.8, 132),
('BLR02', '2026-12-02', 48.9, 84.6, 18.2, 134),
('BLR02', '2026-12-03', 55.1, 99.7, 21.3, 149),
('BLR02', '2026-12-04', 49.7, 88.5, 22.5, 136),
('BLR02', '2026-12-05', 52.5, 98.8, 19.0, 143),
('BLR02', '2026-12-06', 54.2, 94.8, 21.0, 147),
('BLR02', '2026-12-07', 62.5, 118.2, 25.3, 156),
('BLR02', '2026-12-08', 58.8, 114.8, 25.2, 153),
('BLR02', '2026-12-09', NULL, 90.6, 20.1, NULL),
('BLR02', '2026-12-10', 54.1, 95.4, 24.3, 147),
('BLR02', '2026-12-11', 63.3, 113.6, 26.3, 156),
('BLR02', '2026-12-12', 53.1, 104.8, 21.0, 144),
('BLR02', '2026-12-13', 51.9, 92.1, 21.1, 141),
('BLR02', '2026-12-14', 56.5, 106.0, 25.0, 152);

-- BLR03
INSERT INTO readings (station_id, reading_date, pm2_5, pm10, no2, us_aqi) VALUES
('BLR03', '2026-12-01', 30.6, 54.0, 15.2, 91),
('BLR03', '2026-12-02', 32.7, 56.5, 10.4, 95),
('BLR03', '2026-12-03', 27.7, 52.3, 12.8, 86),
('BLR03', '2026-12-04', 32.7, 56.2, 12.4, 95),
('BLR03', '2026-12-05', 32.3, 60.0, 15.7, 94),
('BLR03', '2026-12-06', 31.1, 53.0, 13.8, 92),
('BLR03', '2026-12-07', 38.1, 70.9, 13.8, 107),
('BLR03', '2026-12-08', 38.2, 66.2, 14.9, 108),
('BLR03', '2026-12-09', 36.2, 71.9, 16.7, 103),
('BLR03', '2026-12-10', 34.1, 63.1, 11.7, 98),
('BLR03', '2026-12-11', 43.8, 85.9, 16.3, 121),
('BLR03', '2026-12-12', 31.5, 59.3, 10.5, 93),
('BLR03', '2026-12-13', 33.9, 63.1, 15.2, 97),
('BLR03', '2026-12-14', 40.2, 68.3, 15.0, 113);

-- BLR04
INSERT INTO readings (station_id, reading_date, pm2_5, pm10, no2, us_aqi) VALUES
('BLR04', '2026-12-01', 40.3, 79.7, 26.5, 113),
('BLR04', '2026-12-02', 52.2, 93.6, 28.7, 142),
('BLR04', '2026-12-03', NULL, 106.1, 29.6, NULL),
('BLR04', '2026-12-04', 48.6, 83.6, 30.7, 133),
('BLR04', '2026-12-05', 44.1, 76.7, 26.3, 122),
('BLR04', '2026-12-06', 41.7, 74.2, 27.3, 116),
('BLR04', '2026-12-07', 49.5, 87.3, 29.9, 135),
('BLR04', '2026-12-08', 54.4, 95.8, 31.5, 148),
('BLR04', '2026-12-09', 58.7, 111.2, 34.8, 153),
('BLR04', '2026-12-10', 52.6, 91.3, 29.9, 143),
('BLR04', '2026-12-11', 50.7, 95.1, 28.8, 138),
('BLR04', '2026-12-12', 40.7, 70.1, 25.2, 114),
('BLR04', '2026-12-13', 41.4, 81.6, 27.0, 116),
('BLR04', '2026-12-14', 48.8, 86.4, 30.3, 134);
