# 4 - Window Functions

**Time:** 2:45–3:20 · **Goal:** calculate rankings, "compared to yesterday", and 7-day trends **without losing any rows**.

> **Analogy:** `GROUP BY` is like a class report card that only shows the **class average**: you lose each student's line. A **window function** is like the mark sheet where every student keeps their own line **and** you add a column "rank in class" or "class average" next to each name.

Needs SQLite **3.25 or newer** (`sqlite3 --version`).

---

## GROUP BY vs window: see the difference

```sql
-- GROUP BY: 4 rows (one per station)
SELECT station_id, ROUND(AVG(pm2_5), 1) AS station_avg
FROM readings
GROUP BY station_id;

-- Window: all 56 rows stay, each one gets its station's average next to it
SELECT station_id, reading_date, pm2_5,
       ROUND(AVG(pm2_5) OVER (PARTITION BY station_id), 1) AS station_avg
FROM readings;
```

## The OVER() clause

```text
function() OVER (
    PARTITION BY column      -- split into groups (like GROUP BY, but rows are kept)
    ORDER BY column          -- order inside each group
    ROWS BETWEEN ...         -- (optional) which nearby rows to look at
)
```

- No `PARTITION BY` = the whole table is one window.
- `PARTITION BY station_id` = each station is calculated separately.

## ROW_NUMBER, RANK, DENSE_RANK

```sql
SELECT reading_date, us_aqi,
       ROW_NUMBER() OVER (ORDER BY us_aqi DESC) AS row_num,
       RANK()       OVER (ORDER BY us_aqi DESC) AS rnk,
       DENSE_RANK() OVER (ORDER BY us_aqi DESC) AS dense_rnk
FROM readings
WHERE station_id = 'BLR01'
ORDER BY us_aqi DESC;
```

| reading_date | us_aqi | row_num | rnk | dense_rnk |
| --- | --- | --- | --- | --- |
| 2026-12-10 | 168 | 1 | 1 | 1 |
| 2026-12-09 | 161 | 2 | 2 | 2 |
| 2026-12-11 | 160 | 3 | 3 | 3 |
| 2026-12-14 | 159 | 4 | 4 | 4 |
| 2026-12-07 | 158 | 5 | **5** | **5** |
| 2026-12-08 | 158 | 6 | **5** | **5** |
| 2026-12-03 | 157 | 7 | **7** | **6** |

Two days tie at 158. Think of a race:

| Function | Tie handling | Race example |
| --- | --- | --- |
| `ROW_NUMBER` | Always 1, 2, 3 ... (breaks ties randomly) | Seat numbers |
| `RANK` | Ties share a rank, then **skips** | 1, 2, 2, **4** |
| `DENSE_RANK` | Ties share a rank, **no skip** | 1, 2, 2, **3** |

### Top N per group (very common interview question)

"Worst 2 days for **each** station." We number rows inside each station, then keep numbers 1 and 2. Window functions cannot go in `WHERE` directly, so we wrap the query in a **CTE** (`WITH ... AS`), which is a named temporary result:

```sql
WITH ranked AS (
    SELECT station_id, reading_date, pm2_5,
           ROW_NUMBER() OVER (PARTITION BY station_id ORDER BY pm2_5 DESC) AS rn
    FROM readings
    WHERE pm2_5 IS NOT NULL
)
SELECT station_id, reading_date, pm2_5
FROM ranked
WHERE rn <= 2
ORDER BY station_id, rn;
```

## LAG: compare with the previous row

"Did the air get better or worse than yesterday?"

```sql
SELECT reading_date, pm2_5,
       LAG(pm2_5) OVER (ORDER BY reading_date)                    AS yesterday,
       ROUND(pm2_5 - LAG(pm2_5) OVER (ORDER BY reading_date), 1)   AS change
FROM readings
WHERE station_id = 'BLR01';
```

| reading_date | pm2_5 | yesterday | change |
| --- | --- | --- | --- |
| 2026-12-01 | 60.0 | NULL | NULL |
| 2026-12-02 | 54.7 | 60.0 | -5.3 |
| 2026-12-03 | 64.7 | 54.7 | 10.0 |
| ... | | | |
| 2026-12-10 | 79.8 | 69.2 | 10.6 |

- The first day has no "yesterday", so it is NULL.
- `LEAD()` is the opposite: it looks at the **next** row.
- For all stations at once, add `PARTITION BY station_id` so Peenya is never compared with Silk Board.

## 7-day moving average

One day can be a spike (a festival, a traffic jam). A **7-day moving average** smooths the noise and shows the real **trend**. This is the number you would plot on a CityPulse dashboard.

```sql
SELECT station_id, reading_date, pm2_5,
       ROUND(AVG(pm2_5) OVER (
           PARTITION BY station_id
           ORDER BY reading_date
           ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
       ), 1) AS moving_avg_7d
FROM readings
WHERE station_id = 'BLR02';
```

`ROWS BETWEEN 6 PRECEDING AND CURRENT ROW` = "today plus the 6 rows before it" = 7 days.

| reading_date | pm2_5 | moving_avg_7d |
| --- | --- | --- |
| 2026-12-01 | 48.2 | 48.2 |
| 2026-12-02 | 48.9 | 48.5 |
| ... | | |
| 2026-12-07 | 62.5 | 53.0 |
| 2026-12-08 | 58.8 | 54.5 |
| 2026-12-09 | NULL | 55.5 |
| 2026-12-10 | 54.1 | 55.3 |

Things to notice:

1. The first 6 days average **fewer than 7** values (day 1 averages only itself). Real dashboards often hide these.
2. On 9 Dec the sensor was offline, but the moving average still has a value, because `AVG` skips NULLs.
3. It counts **rows**, not dates. If a whole day's row were missing, the window would reach back 8 days. Clean data first (that is the job of the data engineering pipeline!).

---

## Exercises

**W1.** Number each station's readings by date (1 = first day), using `ROW_NUMBER` with `PARTITION BY`.

**W2.** Rank the 4 stations by average PM2.5 (worst = rank 1). Hint: you can use `RANK() OVER (ORDER BY AVG(pm2_5) DESC)` in a `GROUP BY` query.

**W3.** Find the single **worst day** (highest `us_aqi`) for each station.

**W4.** For Jayanagar (`BLR03`), show each day's PM2.5, the previous day's value, and a column `trend` that says `'worse'`, `'better'` or `'same'`.

**W5.** Show the 7-day moving average of PM2.5 for **all** stations, but only for 7 to 14 December (when the window is full).

<details>
<summary><b>Solutions</b></summary>

```sql
-- W1
SELECT station_id, reading_date,
       ROW_NUMBER() OVER (PARTITION BY station_id ORDER BY reading_date) AS day_no
FROM readings;

-- W2 (BLR01 1, BLR02 2, BLR04 3, BLR03 4)
SELECT station_id,
       ROUND(AVG(pm2_5), 1) AS avg_pm25,
       RANK() OVER (ORDER BY AVG(pm2_5) DESC) AS pollution_rank
FROM readings
GROUP BY station_id;

-- W3
WITH ranked AS (
    SELECT station_id, reading_date, us_aqi,
           ROW_NUMBER() OVER (PARTITION BY station_id ORDER BY us_aqi DESC) AS rn
    FROM readings
    WHERE us_aqi IS NOT NULL
)
SELECT station_id, reading_date, us_aqi
FROM ranked
WHERE rn = 1;

-- W4
SELECT reading_date, pm2_5,
       LAG(pm2_5) OVER (ORDER BY reading_date) AS yesterday,
       CASE
           WHEN LAG(pm2_5) OVER (ORDER BY reading_date) IS NULL THEN NULL
           WHEN pm2_5 > LAG(pm2_5) OVER (ORDER BY reading_date) THEN 'worse'
           WHEN pm2_5 < LAG(pm2_5) OVER (ORDER BY reading_date) THEN 'better'
           ELSE 'same'
       END AS trend
FROM readings
WHERE station_id = 'BLR03';

-- W5 (filter AFTER the window is calculated, so use a CTE)
WITH ma AS (
    SELECT station_id, reading_date, pm2_5,
           ROUND(AVG(pm2_5) OVER (
               PARTITION BY station_id ORDER BY reading_date
               ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
           ), 1) AS moving_avg_7d
    FROM readings
)
SELECT * FROM ma
WHERE reading_date >= '2026-12-07'
ORDER BY station_id, reading_date;
```

**Why W5 needs a CTE:** if you put `WHERE reading_date >= '2026-12-07'` in the same query, the rows from 1 to 6 December are removed **before** the window runs, so the 7 December average would only use 1 day.

</details>

## Recap

- Window functions add a calculated column **and keep every row**.
- `PARTITION BY` = separate calculation per group; `ORDER BY` inside `OVER` = order for ranking or looking back.
- `ROW_NUMBER` / `RANK` / `DENSE_RANK` differ only on ties.
- `LAG` = previous row. `AVG(...) OVER (ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)` = 7-day moving average.
