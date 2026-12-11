# SQL with CityPulse: Atria Offline Session

**Audience:** Atria University, Year 2
**Format:** Offline, hands-on. Saturday, 11:00 AM to 3:20 PM (after the Data Engineering capstone presentations)
**Database:** SQLite (one file, no server, nothing to configure)

In the capstone you **fetched** Bengaluru air-quality data from Open-Meteo and **saved** it. Today we learn to **ask questions** of that data with SQL:

> "Which area had the worst air last week?" "Is the air getting worse day by day?" "What is the 7-day trend?"

## Today's topics

| Time | File | What you will learn |
| --- | --- | --- |
| 11:00–12:00 | [1-sql-basics.md](1-sql-basics.md) | Database, table, row, column, SQL command types, `CREATE`, `INSERT`, `UPDATE`, `DELETE`, constraints |
| 12:00–1:00 | [2-dql.md](2-dql.md) | `SELECT`, `WHERE`, `AND`/`OR`, `BETWEEN`, `IN`, `LIKE`, `IS NULL`, `ORDER BY`, `LIMIT`, `DISTINCT`, `CASE`, `JOIN` |
| 1:00–1:45 | Lunch | |
| 1:45–2:45 | [3-aggregations.md](3-aggregations.md) | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` |
| 2:45–3:20 | [4-window-functions.md](4-window-functions.md) | `OVER`, `PARTITION BY`, `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`, 7-day moving average |
| 3:20–3:30 | [homework.md](homework.md) | Homework |

---

## Setup (do this first, 5 minutes)

### Option A: `sqlite3` in WSL Ubuntu (recommended)

```bash
sudo apt update && sudo apt install -y sqlite3
sqlite3 --version          # needs 3.25 or newer for window functions
```

Get the files and build the database:

```bash
git clone https://github.com/Nency-Ravaliya/Atria-CityPulse.git
cd Atria-CityPulse/atria-offline-session/SQL
sqlite3 citypulse.db < citypulse.sql
sqlite3 citypulse.db
```

Inside `sqlite3`, run these once so results are easy to read:

```sql
.headers on
.mode column
PRAGMA foreign_keys = ON;
```

Useful dot-commands: `.tables` (list tables), `.schema readings` (show a table's design), `.quit` (exit).

### Option B: no internet / `apt` fails? Use Python

Python already has SQLite built in (you installed Python in the Python bootcamp).

```bash
cd Atria-CityPulse/atria-offline-session/SQL
python run_sql.py           # or: python3 run_sql.py
python run_sql.py --reset   # rebuild the database if you broke it
```

Type a query ending with `;` and press Enter.

> Broke the data while practising? Just run `sqlite3 citypulse.db < citypulse.sql` again (or `python run_sql.py --reset`). It rebuilds everything.

---

## The dataset

> These are **sample values** shaped like the Open-Meteo Air Quality API (`pm2_5`, `pm10`, `nitrogen_dioxide`, `us_aqi`). They were generated for practice and are **not real measurements**.

Two tables, 4 stations, 14 days (1 to 14 Dec 2026), **56 readings**.

### `stations` (4 rows)

| station_id | station_name | zone | area_type |
| --- | --- | --- | --- |
| BLR01 | Silk Board | South | traffic |
| BLR02 | Peenya | North | industrial |
| BLR03 | Jayanagar | South | residential |
| BLR04 | Hebbal | North | traffic |

### `readings` (56 rows: one per station per day)

| Column | Type | Meaning |
| --- | --- | --- |
| `reading_id` | INTEGER | Row number, given automatically |
| `station_id` | TEXT | Which station (links to `stations`) |
| `reading_date` | TEXT | Date as `'YYYY-MM-DD'` |
| `pm2_5` | REAL | Fine dust in µg/m³. **NULL means the sensor was offline** (2 rows) |
| `pm10` | REAL | Coarser dust in µg/m³ |
| `no2` | REAL | Nitrogen dioxide in µg/m³ (mostly from vehicles) |
| `us_aqi` | INTEGER | Air Quality Index calculated from PM2.5 |

**US AQI bands** (used in the exercises):

| us_aqi | Category |
| --- | --- |
| 0–50 | Good |
| 51–100 | Moderate |
| 101–150 | Unhealthy for Sensitive Groups |
| 151–200 | Unhealthy |
| 201+ | Very Unhealthy |

The full `CREATE TABLE` and `INSERT` statements are in [citypulse.sql](citypulse.sql).

## How to use these files

1. Read the concept, run every example yourself (do not copy-paste blindly: type the first few).
2. Try each exercise **before** opening the "Solution" section.
3. If your answer is different, compare row counts first, then values.
