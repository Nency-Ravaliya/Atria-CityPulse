# 3 - Aggregations: GROUP BY and HAVING

**Time:** 1:45–2:45 · **Goal:** turn 56 rows into a few useful numbers: totals, averages, worst and best.

> **Analogy:** Your monthly UPI history has 200 payments. You don't read all 200. You ask "how much did I spend **per category**?" (food, travel, recharge). That is `GROUP BY` + `SUM`.

---

## Aggregate functions

They take **many rows** and return **one value**.

| Function | Returns |
| --- | --- |
| `COUNT(*)` | Number of rows |
| `COUNT(column)` | Number of rows where that column is **not NULL** |
| `SUM(column)` | Total |
| `AVG(column)` | Average (ignores NULLs) |
| `MIN(column)` / `MAX(column)` | Smallest / largest |
| `ROUND(value, 1)` | Round to 1 decimal place (not an aggregate, but used with them) |

```sql
SELECT COUNT(*)              AS total_rows,      -- 56
       COUNT(pm2_5)          AS rows_with_pm25,  -- 54 (2 are NULL)
       ROUND(AVG(pm2_5), 1)  AS avg_pm25,        -- 49.7
       MIN(pm2_5)            AS cleanest,
       MAX(pm2_5)            AS worst
FROM readings;
```

> `COUNT(*)` vs `COUNT(pm2_5)` giving different answers is a quick **data-quality check**: it tells you how many values are missing.

## GROUP BY: one result row per group

```sql
SELECT station_id,
       COUNT(*)             AS days,
       ROUND(AVG(pm2_5), 1) AS avg_pm25,
       MAX(pm2_5)           AS worst_pm25
FROM readings
GROUP BY station_id;
```

| station_id | days | avg_pm25 | worst_pm25 |
| --- | --- | --- | --- |
| BLR01 | 14 | 62.0 | 79.8 |
| BLR02 | 14 | 54.5 | 63.3 |
| BLR03 | 14 | 34.5 | 43.8 |
| BLR04 | 14 | 48.0 | 58.7 |

**How it works (draw this):** SQL makes 4 buckets, one per station, drops each station's 14 rows into its bucket, then runs `AVG` inside each bucket.

> **Golden rule:** every column in `SELECT` must be either **in the `GROUP BY`** or **inside an aggregate function**. (SQLite does not always stop you, but other databases will, and the answer can be wrong.)

### GROUP BY with JOIN

```sql
-- Average PM2.5 by type of area
SELECT s.area_type,
       ROUND(AVG(r.pm2_5), 1) AS avg_pm25
FROM readings r
JOIN stations s ON r.station_id = s.station_id
GROUP BY s.area_type
ORDER BY avg_pm25 DESC;
-- traffic 55.3, industrial 54.5, residential 34.5
```

### GROUP BY more than one column

```sql
SELECT s.zone, s.area_type, COUNT(*) AS readings
FROM readings r
JOIN stations s ON r.station_id = s.station_id
GROUP BY s.zone, s.area_type;
```

## WHERE vs HAVING

| | `WHERE` | `HAVING` |
| --- | --- | --- |
| Filters | **rows**, before grouping | **groups**, after grouping |
| Can use `AVG()`, `COUNT()`? | No | Yes |

```sql
-- WHERE: count only the unhealthy days, per station
SELECT station_id, COUNT(*) AS unhealthy_days
FROM readings
WHERE us_aqi > 150
GROUP BY station_id;
-- BLR01 10, BLR02 4, BLR04 1  (BLR03 has none, so it does not appear)

-- HAVING: keep only stations whose AVERAGE is above 50
SELECT station_id, ROUND(AVG(pm2_5), 1) AS avg_pm25
FROM readings
GROUP BY station_id
HAVING AVG(pm2_5) > 50;
-- BLR01 62.0, BLR02 54.5
```

Order of running: `FROM` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `ORDER BY` → `LIMIT`.

## Bonus: grouping by day of week

`strftime('%w', date)` gives the weekday as text: `'0'` = Sunday ... `'6'` = Saturday.

```sql
SELECT station_id,
       CASE WHEN strftime('%w', reading_date) IN ('0', '6') THEN 'weekend' ELSE 'weekday' END AS day_type,
       ROUND(AVG(pm2_5), 1) AS avg_pm25
FROM readings
GROUP BY station_id, day_type
ORDER BY station_id, day_type;
```

Discuss: which station changes the most at the weekend, and why? (Hint: look at `area_type`.)

---

## Exercises

**A1.** How many readings does each station have, and how many of them have a PM2.5 value?

**A2.** For each station show the average `no2`, rounded to 1 decimal, highest first. Which kind of area has the most NO2?

**A3.** For each **zone** (North / South), show the highest `us_aqi` ever recorded.

**A4.** Find the 3 days with the worst **city-wide** average PM2.5 (average of all stations that day).

**A5.** Which stations had **more than 3** unhealthy days (`us_aqi > 150`)?

**A6.** Show the average PM2.5 for each `area_type`, but only for the **second week** (8 to 14 December), and only show area types whose average is **above 40**.

<details>
<summary><b>Solutions</b></summary>

```sql
-- A1 (BLR02 and BLR04 have 13 values out of 14)
SELECT station_id, COUNT(*) AS total, COUNT(pm2_5) AS with_pm25
FROM readings
GROUP BY station_id;

-- A2 (traffic stations BLR01 and BLR04 are on top: vehicles produce NO2)
SELECT station_id, ROUND(AVG(no2), 1) AS avg_no2
FROM readings
GROUP BY station_id
ORDER BY avg_no2 DESC;

-- A3
SELECT s.zone, MAX(r.us_aqi) AS worst_aqi
FROM readings r
JOIN stations s ON r.station_id = s.station_id
GROUP BY s.zone;

-- A4 (2026-12-11 = 56.5, 2026-12-10 = 55.1, 2026-12-09 = 54.7)
SELECT reading_date, ROUND(AVG(pm2_5), 1) AS city_avg
FROM readings
GROUP BY reading_date
ORDER BY city_avg DESC
LIMIT 3;

-- A5 (BLR01 with 10, BLR02 with 4)
SELECT station_id, COUNT(*) AS unhealthy_days
FROM readings
WHERE us_aqi > 150
GROUP BY station_id
HAVING COUNT(*) > 3;

-- A6 (WHERE filters the dates, HAVING filters the groups)
SELECT s.area_type, ROUND(AVG(r.pm2_5), 1) AS avg_pm25
FROM readings r
JOIN stations s ON r.station_id = s.station_id
WHERE r.reading_date BETWEEN '2026-12-08' AND '2026-12-14'
GROUP BY s.area_type
HAVING AVG(r.pm2_5) > 40
ORDER BY avg_pm25 DESC;
```

</details>

## Recap

- Aggregates squash many rows into one number. `AVG`, `COUNT(col)` ignore NULLs; `COUNT(*)` does not.
- `GROUP BY` = one result row per bucket.
- `WHERE` filters rows before grouping; `HAVING` filters groups after.
