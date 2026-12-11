# 2 - DQL: Asking Questions with SELECT

**Time:** 12:00–1:00 · **Goal:** read exactly the rows and columns you need, in the order you need.

> **Analogy:** `SELECT` is like using filters in a shopping app. You pick **what to show** (columns), **which items** (filter with `WHERE`), **sort** by price (`ORDER BY`), and **show top 5** (`LIMIT`).

---

## The shape of a query

```text
SELECT   columns          -- 5. what to show
FROM     table            -- 1. where the data lives
WHERE    row filter       -- 2. which rows to keep
ORDER BY column           -- 6. sort
LIMIT    n;               -- 7. how many rows
```

You **write** it in this order, but the database **runs** it as: `FROM` → `WHERE` → (`GROUP BY` → `HAVING`, next topic) → `SELECT` → `ORDER BY` → `LIMIT`.

## SELECT columns

```sql
SELECT * FROM stations;                                   -- all columns
SELECT station_name, area_type FROM stations;             -- chosen columns
SELECT station_id, reading_date, pm2_5 AS pm25 FROM readings;  -- AS renames a column (alias)
SELECT station_id, reading_date, pm10 - pm2_5 AS coarse_dust FROM readings;  -- calculated column
```

> `SELECT *` is fine for exploring. In real code, name the columns you need.

## WHERE: filter rows

```sql
SELECT * FROM readings WHERE station_id = 'BLR03';         -- text needs 'single quotes'
SELECT * FROM readings WHERE pm2_5 > 60;                   -- numbers: no quotes
SELECT * FROM readings WHERE reading_date = '2026-12-10';
```

| Operator | Meaning |
| --- | --- |
| `=` `!=` (or `<>`) | Equal, not equal |
| `>` `<` `>=` `<=` | Comparison |
| `AND`, `OR`, `NOT` | Combine conditions |
| `BETWEEN a AND b` | In a range, **including** both ends |
| `IN (a, b, c)` | Matches any value in the list |
| `LIKE 'S%'` | Text pattern: `%` = any characters, `_` = exactly one character |
| `IS NULL`, `IS NOT NULL` | Missing / not missing |

```sql
-- AND: both must be true
SELECT * FROM readings WHERE station_id = 'BLR01' AND pm2_5 > 65;

-- OR: either can be true (use brackets when mixing AND and OR!)
SELECT * FROM readings
WHERE (station_id = 'BLR01' OR station_id = 'BLR04') AND us_aqi > 155;

-- IN: shorter than many ORs
SELECT * FROM readings WHERE station_id IN ('BLR01', 'BLR04') AND us_aqi > 155;

-- BETWEEN works on dates stored as YYYY-MM-DD
SELECT * FROM readings
WHERE station_id = 'BLR01' AND reading_date BETWEEN '2026-12-05' AND '2026-12-07';

-- LIKE
SELECT * FROM stations WHERE station_name LIKE 'P%';       -- starts with P
SELECT * FROM stations WHERE station_name LIKE '%board%';  -- contains "board"
```

## NULL: the special "unknown" value

```sql
SELECT * FROM readings WHERE pm2_5 = NULL;     -- returns NOTHING (trap!)
SELECT * FROM readings WHERE pm2_5 IS NULL;    -- correct: 2 rows
```

> NULL means "unknown". Is unknown equal to unknown? SQL says "unknown", so `= NULL` never matches. Always use `IS NULL` / `IS NOT NULL`.

## ORDER BY, LIMIT, DISTINCT

```sql
-- Worst 5 days by AQI (highest first)
SELECT station_id, reading_date, us_aqi
FROM readings
ORDER BY us_aqi DESC
LIMIT 5;

-- Sort by two columns: station A to Z, then newest date first
SELECT station_id, reading_date, pm2_5
FROM readings
ORDER BY station_id ASC, reading_date DESC;

-- Unique values only
SELECT DISTINCT area_type FROM stations;
```

## CASE: add your own labels (if / else inside SQL)

```sql
SELECT reading_date, us_aqi,
       CASE
           WHEN us_aqi IS NULL THEN 'No data'
           WHEN us_aqi <= 50  THEN 'Good'
           WHEN us_aqi <= 100 THEN 'Moderate'
           WHEN us_aqi <= 150 THEN 'Unhealthy for Sensitive Groups'
           ELSE 'Unhealthy'
       END AS aqi_category
FROM readings
WHERE station_id = 'BLR03';
```

`CASE` checks conditions top to bottom and stops at the first true one, just like `if / elif / else` in Python.

## JOIN: combine two tables

`readings` only has `BLR01`. People want to see "Silk Board". The name lives in `stations`, so we **join** on the common column.

```sql
SELECT s.station_name, s.area_type, r.reading_date, r.us_aqi
FROM readings AS r
JOIN stations AS s ON r.station_id = s.station_id
WHERE r.reading_date = '2026-12-10'
ORDER BY r.us_aqi DESC;
```

- `r` and `s` are short nicknames (aliases) for the tables.
- `JOIN` (also called `INNER JOIN`) keeps rows that match in **both** tables.
- `LEFT JOIN` keeps **all** rows from the left table, even with no match (the missing side becomes NULL).

---

## Exercises

**D1.** Show the name and zone of every station.

**D2.** Show all readings for **Jayanagar (BLR03)**, oldest date first.

**D3.** Show `station_id`, `reading_date`, `pm2_5` for readings where PM2.5 is above 60, highest first. How many rows?

**D4.** Which readings have a missing PM2.5 value? (Station and date.)

**D5.** Show readings from the two **traffic** stations (`BLR01`, `BLR04`) for 12 to 14 December.

**D6.** Show the 3 **cleanest** days (lowest `us_aqi`) across all stations. Ignore missing values.

**D7.** For Silk Board (`BLR01`), label each day `'Unhealthy'` if `us_aqi > 150`, otherwise `'Not unhealthy'`.

**D8.** Using a JOIN, show `station_name`, `reading_date`, `pm2_5` for every **North** zone reading where PM2.5 is above 55.

<details>
<summary><b>Solutions</b></summary>

```sql
-- D1
SELECT station_name, zone FROM stations;

-- D2 (14 rows)
SELECT * FROM readings WHERE station_id = 'BLR03' ORDER BY reading_date;

-- D3 (11 rows; top is BLR01 on 2026-12-10 with 79.8)
SELECT station_id, reading_date, pm2_5
FROM readings
WHERE pm2_5 > 60
ORDER BY pm2_5 DESC;

-- D4 (2 rows: BLR02 on 2026-12-09, BLR04 on 2026-12-03)
SELECT station_id, reading_date FROM readings WHERE pm2_5 IS NULL;

-- D5 (6 rows)
SELECT * FROM readings
WHERE station_id IN ('BLR01', 'BLR04')
  AND reading_date BETWEEN '2026-12-12' AND '2026-12-14'
ORDER BY station_id, reading_date;

-- D6 (all Jayanagar: 2026-12-03 = 86, 2026-12-01 = 91, 2026-12-06 = 92)
SELECT station_id, reading_date, us_aqi
FROM readings
WHERE us_aqi IS NOT NULL
ORDER BY us_aqi ASC
LIMIT 3;

-- D7
SELECT reading_date, us_aqi,
       CASE WHEN us_aqi > 150 THEN 'Unhealthy' ELSE 'Not unhealthy' END AS label
FROM readings
WHERE station_id = 'BLR01';

-- D8
SELECT s.station_name, r.reading_date, r.pm2_5
FROM readings r
JOIN stations s ON r.station_id = s.station_id
WHERE s.zone = 'North' AND r.pm2_5 > 55
ORDER BY r.pm2_5 DESC;
```

**Why D6 needs `IS NOT NULL`:** in SQLite, NULLs sort **first** in ascending order, so without the filter the two "sensor offline" rows would show up as the "cleanest" days.

</details>

## Recap

- `SELECT` picks columns, `WHERE` picks rows, `ORDER BY` sorts, `LIMIT` cuts.
- Text in `'quotes'`, numbers without. Brackets when mixing `AND`/`OR`.
- `IS NULL`, never `= NULL`.
- `JOIN ... ON` links tables through a common column.
