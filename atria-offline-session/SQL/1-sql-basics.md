# 1 - SQL Basics

**Time:** 11:00–12:00 · **Goal:** understand what a database is, then create a table and add, change and remove rows.

---

## What is a database?

Think of your **college attendance register**:

| Register idea | Database word |
| --- | --- |
| The whole register book | **Database** |
| One page for one subject | **Table** |
| One line for one student | **Row** (record) |
| A heading like "Name" or "Roll No" | **Column** (field) |
| Roll number (unique for each student) | **Primary key** |

A **relational database** stores data in tables that can be linked to each other. In CityPulse:

```
stations                         readings
+-----------+--------------+     +------------+-----------+--------------+-------+
| station_id| station_name |     | reading_id | station_id| reading_date | pm2_5 |
+-----------+--------------+     +------------+-----------+--------------+-------+
| BLR01     | Silk Board   |<----| 1          | BLR01     | 2026-12-01   | 60.0  |
| BLR02     | Peenya       |     | 2          | BLR01     | 2026-12-02   | 54.7  |
+-----------+--------------+     +------------+-----------+--------------+-------+
   primary key                        foreign key (points to stations)
```

**Why not just keep a CSV file?** A CSV is fine for one person and small data. A database lets you ask questions quickly, stops bad data from coming in (rules called **constraints**), and lets many programs read the same data safely.

**SQL** (Structured Query Language) is the language we use to talk to the database. It reads almost like English:

```sql
SELECT station_name FROM stations WHERE zone = 'South';
```

## Types of SQL commands

| Group | Full name | Commands | Daily-life example |
| --- | --- | --- | --- |
| **DDL** | Data Definition Language | `CREATE`, `ALTER`, `DROP` | Printing a new blank register |
| **DML** | Data Manipulation Language | `INSERT`, `UPDATE`, `DELETE` | Writing, correcting, striking out a line |
| **DQL** | Data Query Language | `SELECT` | Reading the register to answer a question |
| **DCL** | Data Control Language | `GRANT`, `REVOKE` | Who is allowed to see the register |
| **TCL** | Transaction Control Language | `COMMIT`, `ROLLBACK` | "Save" or "undo" a group of changes |

Today we use DDL, DML and (mostly) DQL. SQLite has no users, so DCL does not apply here.

## SQLite data types

| Type | Stores | Example |
| --- | --- | --- |
| `INTEGER` | Whole numbers | `154` |
| `REAL` | Decimal numbers | `60.5` |
| `TEXT` | Words, and dates as `'YYYY-MM-DD'` | `'Silk Board'`, `'2026-12-01'` |
| `NULL` | "Unknown / missing" (not zero, not empty) | sensor offline |

> SQLite has no separate DATE type. We store dates as text in `YYYY-MM-DD` format, so they sort correctly.

---

## Step 1: Explore the database

```sql
.tables
.schema stations
SELECT * FROM stations;
```

## Step 2: CREATE TABLE

We will make our own small practice table, so the main data stays safe.

```sql
CREATE TABLE my_readings (
    id         INTEGER PRIMARY KEY,   -- unique number for each row
    area       TEXT NOT NULL,         -- must always have a value
    read_date  TEXT NOT NULL,
    pm2_5      REAL CHECK (pm2_5 >= 0)  -- dust can never be negative
);
```

| Constraint | Meaning |
| --- | --- |
| `PRIMARY KEY` | Unique identity for each row (like a roll number) |
| `NOT NULL` | Value is required |
| `UNIQUE` | No two rows can have the same value |
| `CHECK (...)` | Value must pass a rule |
| `REFERENCES other(col)` | **Foreign key**: value must exist in another table |

## Step 3: INSERT rows

```sql
-- One row, naming the columns (best practice)
INSERT INTO my_readings (area, read_date, pm2_5)
VALUES ('Koramangala', '2026-12-01', 41.5);

-- Many rows at once
INSERT INTO my_readings (area, read_date, pm2_5) VALUES
('Koramangala', '2026-12-02', 47.0),
('Whitefield',  '2026-12-01', 55.2),
('Whitefield',  '2026-12-02', NULL);     -- sensor was offline

SELECT * FROM my_readings;
```

We did not give `id`: SQLite fills it in (1, 2, 3, 4) because it is an `INTEGER PRIMARY KEY`.

## Step 4: UPDATE rows

The Whitefield sensor came back online and we got the missing value:

```sql
UPDATE my_readings
SET pm2_5 = 52.8
WHERE area = 'Whitefield' AND read_date = '2026-12-02';
```

> **Danger:** `UPDATE my_readings SET pm2_5 = 0;` with **no `WHERE`** changes **every** row. Always write the `WHERE` first.

## Step 5: DELETE rows

```sql
DELETE FROM my_readings WHERE id = 1;
SELECT * FROM my_readings;
```

> Same danger: `DELETE FROM my_readings;` with no `WHERE` empties the whole table.

Tip: before an `UPDATE` or `DELETE`, run a `SELECT` with the **same `WHERE`** to see which rows will be touched.

## Step 6: Constraints protect your data

Run each line and read the error message:

```sql
INSERT INTO my_readings (area, read_date, pm2_5) VALUES (NULL, '2026-12-03', 30);
-- Error: NOT NULL constraint failed: my_readings.area

INSERT INTO my_readings (area, read_date, pm2_5) VALUES ('Hebbal', '2026-12-03', -5);
-- Error: CHECK constraint failed

INSERT INTO readings (station_id, reading_date, pm2_5) VALUES ('BLR01', '2026-12-01', 50);
-- Error: UNIQUE constraint failed (BLR01 already has a reading for that day)

INSERT INTO readings (station_id, reading_date, pm2_5) VALUES ('BLR99', '2026-12-01', 50);
-- Error: FOREIGN KEY constraint failed (there is no station BLR99)
```

> In the `sqlite3` tool, foreign keys are checked only after `PRAGMA foreign_keys = ON;`. Run it at the start of every session.

This is exactly why databases beat CSV files: a CSV would happily accept all four bad rows.

## Step 7: ALTER and DROP

```sql
ALTER TABLE my_readings ADD COLUMN remarks TEXT;   -- add a new column
SELECT * FROM my_readings;                          -- new column is NULL for old rows
DROP TABLE my_readings;                             -- delete the whole table (cannot undo!)
```

---

## Exercises

**B1.** Create a table `station_visits` with columns: `visit_id` (integer primary key), `station_id` (text, required), `visit_date` (text, required), `technician` (text), `note` (text).

**B2.** Insert three visits: BLR02 on 2026-12-09 by Ravi with note `'sensor offline'`; BLR04 on 2026-12-03 by Asha with note `'sensor offline'`; BLR01 on 2026-12-10 by Ravi with note `'routine check'`.

**B3.** The BLR01 visit was actually done by Meena. Fix it.

**B4.** Delete the routine check visit, then show all rows. How many are left?

**B5.** Add a new station `BLR05`, `Whitefield`, zone `East`, area type `traffic` to `stations`. Then try to add `BLR06`, `Airport`, zone `North`, area type `airport`. What happens and why?

**B6.** Delete `BLR05` again so the main dataset is back to 4 stations.

<details>
<summary><b>Solutions</b></summary>

```sql
-- B1
CREATE TABLE station_visits (
    visit_id   INTEGER PRIMARY KEY,
    station_id TEXT NOT NULL,
    visit_date TEXT NOT NULL,
    technician TEXT,
    note       TEXT
);

-- B2
INSERT INTO station_visits (station_id, visit_date, technician, note) VALUES
('BLR02', '2026-12-09', 'Ravi', 'sensor offline'),
('BLR04', '2026-12-03', 'Asha', 'sensor offline'),
('BLR01', '2026-12-10', 'Ravi', 'routine check');

-- B3 (check first, then update)
SELECT * FROM station_visits WHERE station_id = 'BLR01';
UPDATE station_visits SET technician = 'Meena' WHERE station_id = 'BLR01';

-- B4  -> 2 rows left
DELETE FROM station_visits WHERE note = 'routine check';
SELECT * FROM station_visits;

-- B5
INSERT INTO stations (station_id, station_name, zone, area_type)
VALUES ('BLR05', 'Whitefield', 'East', 'traffic');          -- works
INSERT INTO stations (station_id, station_name, zone, area_type)
VALUES ('BLR06', 'Airport', 'North', 'airport');            -- fails
-- CHECK constraint failed: area_type must be 'traffic', 'industrial' or 'residential'

-- B6
DELETE FROM stations WHERE station_id = 'BLR05';
SELECT COUNT(*) FROM stations;   -- 4
```

</details>

## Recap

- Database → tables → rows and columns. Primary key = unique identity; foreign key = link to another table.
- DDL builds the structure, DML changes the rows, DQL reads them.
- Constraints stop bad data at the door.
- Never run `UPDATE` or `DELETE` without a `WHERE`.
