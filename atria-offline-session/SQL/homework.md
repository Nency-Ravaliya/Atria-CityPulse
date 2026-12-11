# SQL Homework

Use the same `citypulse.db`. Save all your queries in one file called `homework.sql` (with a `-- H1` comment above each answer), push it to your GitHub repo, and submit the link through the usual Google Form.

**H1. (Basics)** Create a table `alerts` with `alert_id` (integer primary key), `station_id` (required, must exist in `stations`), `alert_date` (required) and `level` (only `'warning'` or `'danger'` allowed). Insert 2 valid rows, then write one insert that **fails** and add a comment explaining why.

**H2. (DQL)** List every reading where PM10 is more than **1.9 times** the PM2.5 value. Show station name (JOIN), date, pm2_5 and pm10.

**H3. (DQL)** Show all readings from the **weekend** days (5, 6, 12, 13 December) for South zone stations, sorted by `us_aqi` from worst to best.

**H4. (Aggregation)** For each station, show the number of days in each AQI category (`Moderate`, `Unhealthy for Sensitive Groups`, `Unhealthy`). Hint: `GROUP BY station_id, category`, where category comes from a `CASE`.

**H5. (Aggregation)** Compare the **first week** (1 to 7 Dec) with the **second week** (8 to 14 Dec): average PM2.5 per station per week. Did the air get better or worse?

**H6. (Window)** For each station, find the day with the **biggest jump** in PM2.5 compared with the day before. (Use `LAG` with `PARTITION BY`, then pick the top row per station.)

**H7. (Window, stretch)** Show, for every reading, the station's PM2.5 **minus the city average for that same day**. Which station is above the city average most often?

**Reflection (2 to 3 lines):** In your capstone pipeline, where would these SQL queries fit: before saving the data, after saving it, or both? Why?
