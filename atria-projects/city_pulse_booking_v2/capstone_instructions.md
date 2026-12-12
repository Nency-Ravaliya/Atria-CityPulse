# Capstone Project: City Pulse Booking: Appointment Scheduling & Center Analytics

## 1. Project Overview
* **Project Name:** City Pulse Booking
* **Industry Domain:** Wellness & Lifestyle (Multi-City Appointment Booking Operations)
* **Primary Technology:** Python (`pandas`, `numpy`, `matplotlib`)
* **Architecture:** Medallion pipeline (Bronze → Silver → Gold → BI)
* **Development Environment:** Visual Studio Code (VS Code)
* **Dataset:** `data/raw_data.csv` (1,235 raw booking records across 5 major cities in 2025)

**Business Context:**
City Pulse Booking manages appointment scheduling for wellness and lifestyle centers across **Mumbai, Pune, Bengaluru, Delhi, and Hyderabad**. Centers offer five service lines — Wellness & Spa, Fitness Studio, Home Consultation, Personal Styling, and Tech Repair — across tiered membership plans. The operations team exported a full year of booking logs (`raw_data.csv`), but online portal sync failures, member self-service edits, and manual front-desk overrides introduced data anomalies. Your objective is to build a reproducible, CLI-enabled **Pandas data engineering and center analytics pipeline** in VS Code that cleans the data, enriches it, surfaces booking KPIs, and produces chart images for leadership.

**Pipeline Layers:**

| Layer | Script | Purpose | Reads | Writes |
| :--- | :--- | :--- | :--- | :--- |
| Bronze | `scripts/bronze.py` | Data cleaning | `data/raw_data.csv` | `data/bronze_data.csv` |
| Silver | `scripts/silver.py` | Data enrichment | `data/bronze_data.csv` | `data/silver_data.csv` |
| Gold | `scripts/gold.py` | Center KPIs (supports `--city`) | `data/silver_data.csv` | `reports/gold_*.csv` |
| BI | `scripts/bi.py` | Business intelligence (charts) | `data/silver_data.csv`, `reports/gold_*.csv` | `reports/*.png` |

---

## 2. Required Project Structure
Create the following exact directory and file hierarchy in your VS Code workspace before writing code:

```text
city-pulse-booking/
├── readme.md
├── setup.sh
├── requirement.txt
├── data/
│   └── raw_data.csv
├── scripts/
│   ├── bronze.py
│   ├── silver.py
│   ├── gold.py
│   └── bi.py
└── reports/
```

*(Note: Each script saves its output so the next layer can ingest it cleanly. The `reports/` folder is where all gold summary CSVs and BI chart PNGs are saved.)*

---

## 3. VS Code Setup & Execution Guidelines

### Step 1: Initialize Workspace in VS Code
1. Create a folder named `city-pulse-booking` and place the provided `raw_data.csv` inside `city-pulse-booking/data/`.
2. Open VS Code, go to **File > Open Folder...**, and open `city-pulse-booking`.
3. Launch the VS Code Integrated Terminal with `` Ctrl+` `` (Windows/Linux) or `` Cmd+` `` (macOS).

### Step 2: Configure `requirement.txt`
Create `requirement.txt` in the project root:
```text
pandas>=2.0.0
numpy>=1.24.0
matplotlib>=3.7.0
```

### Step 3: Configure `setup.sh`
Create `setup.sh` in the project root to provision the folders, virtual environment, and dependencies:
```bash
#!/usr/bin/env bash
set -e

echo "Initializing City Pulse Booking workspace..."
mkdir -p data scripts reports

if [ ! -d ".venv" ]; then
    python3 -m venv .venv
    echo "Virtual environment created at .venv"
fi

source .venv/bin/activate
pip install --upgrade pip
pip install -r requirement.txt

echo "Setup complete! Activate via: source .venv/bin/activate"
```
*(Windows users can execute `setup.sh` in Git Bash inside VS Code or activate via `.venv\Scripts\activate`.)*

### Step 4: Select Interpreter & Execute Pipeline in VS Code
1. Run `bash setup.sh` in the terminal.
2. Open the Command Palette (`Ctrl+Shift+P` / `Cmd+Shift+P`), select **Python: Select Interpreter**, and choose `./.venv/bin/python`.
3. Create `readme.md` documenting your architecture, cleaning rules, enrichment features, CLI flags, center performance findings, and embedded chart images from `reports/`.
4. Run the scripts sequentially (note that `gold.py` supports an optional `--city` filter flag via `argparse`, defaulting to `ALL`):
   ```bash
   python scripts/bronze.py
   python scripts/silver.py
   python scripts/gold.py --city ALL
   python scripts/bi.py
   ```

---

## 4. Dataset Schema (`data/raw_data.csv`)

| Column Name | Expected Type | Description & Known Data Anomalies |
| :--- | :--- | :--- |
| `Booking_ID` | `str` | Unique appointment booking identifier (`BKG-30001` onward); contains exact duplicates and duplicate booking IDs with different records. |
| `Appointment_Date` | `datetime64` | Scheduled appointment date in 2025; mixed formats (`YYYY-MM-DD`, `DD/MM/YYYY`, `Mon DD, YYYY`, `YYYY/MM/DD`), nulls, and potentially invalid dates. |
| `Center_City` | `str` | Wellness center city; inconsistent casing, all-caps variants, and typos (`Mumabi`, `Bangalore`, `New Delhi`, `NEW DELHI`, `hyd`, `MUMBAI`). |
| `Center_Zone` | `str` | Geographic zone (`West`, `South`, `North`); ~8% missing values. |
| `Member_ID` | `str` | Member account identifier (`MEM-2001` onward); extra spaces around values and nulls representing walk-in clients without registered accounts. |
| `Membership_Tier` | `str` | Member plan tier (`Standard`, `Silver`, `Gold`, `Platinum`); inconsistent casing (`gold`, `PLATINUM`, `STANDARD`) and nulls. |
| `Service_Category` | `str` | Booked service line (`Wellness & Spa`, `Fitness Studio`, `Home Consultation`, `Personal Styling`, `Tech Repair`); trailing spaces, inconsistent casing, and all-caps variants. |
| `Package_Code` | `str` | Service package identifier (e.g., `PKG-WS-101`); 15 valid packages across 5 service lines. |
| `Slots_Booked` | `int` | Number of appointment slots reserved; includes negative values, zeros, text numbers (`two`, `three`), padded values, and system errors (`500`, `999`). |
| `Slot_Fee` | `float` | Per-slot fee in USD; includes `$` signs, extra spaces, negative entries, and missing values. |
| `Voucher_Discount` | `float` | Member voucher or promo discount; mixed formats (`0.15`, `15%`, `10`), invalid values (`-0.1`, `150`), and nulls. |
| `Payment_Mode` | `str` | Payment method (`UPI`, `Credit Card`, `Debit Card`, `Digital Wallet`, `Pay at Venue`); abbreviations (`CC`, `DC`, `Wallet`, `Venue`), mixed case, and nulls. |
| `Booking_Status` | `str` | Appointment outcome (`Attended`, `Cancelled`, `No-Show`, `Rescheduled`); inconsistent casing (`ATTENDED`, `attended`, `NO-SHOW`). |
| `Experience_Rating` | `float` | Post-visit member experience rating (`1.0` to `5.0`); includes nulls and out-of-range values (`0.0`, `-1.0`). |
| `Lead_Time_Days` | `int` | Days between booking and appointment; includes `' days'` suffixes (`'7 days'`), negative values (`-2`), and nulls. |

---

## 5. Bronze Layer: Data Cleaning Objectives (`scripts/bronze.py`)

Implement all **10 cleaning objectives** in `scripts/bronze.py` using `pandas`. The script reads `data/raw_data.csv` and saves the cleaned output to `data/bronze_data.csv`.

1. **Booking Deduplication:** Remove exact duplicate rows (`drop_duplicates()`) and resolve duplicate `Booking_ID` entries by keeping the first valid booking record.
2. **Whitespace & Text Standardization:** Strip leading/trailing spaces across all string columns and convert `Service_Category`, `Membership_Tier`, and `Booking_Status` to `Title Case`. Standardize `Payment_Mode` abbreviations (`'cc'`/`'credit card'` → `'Credit Card'`, `'dc'` → `'Debit Card'`, `'wallet'`/`'digital wallet'` → `'Digital Wallet'`, `'venue'`/`'pay at venue'` → `'Pay at Venue'`, `'upi'` → `'UPI'`, and nulls → `'Unknown'`).
3. **Center City Normalization:** Map all spelling variants and typos in `Center_City` to 5 canonical city names: `'Mumbai'` (`'Mumabi'`, `'MUMBAI'`, `'mumbai'`), `'Pune'` (`'PUNE'`, `'pune'`), `'Bengaluru'` (`'Bangalore'`, `'BANGALORE'`, `'bengaluru'`), `'Delhi'` (`'New Delhi'`, `'NEW DELHI'`, `'delhi'`), and `'Hyderabad'` (`'hyd'`, `'HYDERABAD'`, `'hyderabad'`).
4. **Multi-Format Date Parsing:** Parse `Appointment_Date` across mixed date formats (`pd.to_datetime(..., format='mixed', dayfirst=True, errors='coerce')`) and drop rows with `NaT`.
5. **Numeric String Sanitization:** Map text numbers in `Slots_Booked` (`'two'` → `2`, `'three'` → `3`); strip `$` and `,` from `Slot_Fee`; strip `' days'` suffixes from `Lead_Time_Days`; coerce all three columns to numeric types.
6. **Voucher Discount Normalization:** Normalize `Voucher_Discount` into clean decimals (`0.0` to `0.50`) by parsing `%` strings (`'15%'` → `0.15`), scaling whole numbers (`10` → `0.10`), filling nulls with `0.0`, and resetting out-of-bounds values (`< 0` or `> 0.50`) to `0.0`.
7. **Domain-Driven Imputation:** Impute missing `Center_Zone` from `Center_City` (`Mumbai`/`Pune` → `'West'`, `Bengaluru`/`Hyderabad` → `'South'`, `Delhi` → `'North'`); fill missing `Member_ID` with `'WALK-IN'`; fill missing `Membership_Tier` with `'Standard'`; replace `Slot_Fee <= 0` with `NaN` and impute using the median `Slot_Fee` per `Package_Code`.
8. **Slots & Lead Time Outlier Filtering:** Drop rows where `Slots_Booked <= 0` or `Slots_Booked > 20` and cast `Slots_Booked` to `int`; replace negative `Lead_Time_Days` (`< 0`) with `NaN` and impute with the column median (`int`).
9. **Experience Rating Validation & Imputation:** Set out-of-range `Experience_Rating` values (`< 1.0` or `> 5.0`) to `NaN`, then impute missing ratings using the median rating grouped by `Service_Category` (rounded to 1 decimal place).
10. **Verification & Clean Export:** Assert zero remaining null values, print a row-audit log (row counts before and after each step), and export to `data/bronze_data.csv`.

---

## 6. Silver Layer: Data Enrichment Objectives (`scripts/silver.py`)

Implement all **7 enrichment objectives** in `scripts/silver.py` using `pandas`. The script reads `data/bronze_data.csv` and saves the enriched output to `data/silver_data.csv`.

1. **Revenue Features:** Create `Gross_Revenue` (`Slots_Booked * Slot_Fee`), `Net_Revenue` (`Gross_Revenue * (1 - Voucher_Discount)`), and `Voucher_Amount` (`Gross_Revenue - Net_Revenue`).
2. **Calendar Features:** Create `Appointment_Month` (`YYYY-MM`), `Appointment_DayOfWeek` (day name), and `Is_Weekend` (`True` for Saturday/Sunday).
3. **Voucher Tier Feature:** Create `Voucher_Tier` with four labels: `0% (Full Price)`, `1%–10% (Low)`, `11%–20% (Medium)`, and `>20% (Deep)`.
4. **Lead Time Bucket Feature:** Create `Lead_Time_Bucket` with four labels: `Same-Day` (0 days), `Short (1–3 days)`, `Standard (4–7 days)`, and `Advance (>7 days)`.
5. **Walk-In Flag:** Create `Is_Walk_In` (`True` where `Member_ID == 'WALK-IN'`).
6. **Revenue Loss Feature:** Create `Revenue_Lost` equal to `Gross_Revenue` for `Cancelled` and `No-Show` bookings, and `0` otherwise.
7. **Verification & Enriched Export:** Assert zero null values, round all monetary columns to 2 decimal places, print the final column list and shape, and export to `data/silver_data.csv`.

---

## 7. Gold Layer: Business Analysis Objectives (`scripts/gold.py`)

Implement all **10 analytical objectives** in `scripts/gold.py` using `pandas` (supporting `--city` CLI filtering via `argparse`, defaulting to `'ALL'`). The script reads `data/silver_data.csv`, prints formatted tables to the console, and exports each summary as a CSV to `reports/` (for example `reports/gold_city_leaderboard.csv`).

1. **Executive Booking Topline KPIs:** Filter for `'Attended'` bookings and compute Total Attended Bookings, Total Slots Booked, Gross Revenue, Total Voucher Discount, Net Revenue, and Average Booking Value (ABV).
2. **City & Zone Revenue Leaderboard:** Aggregate attended bookings by `Center_Zone` and `Center_City` to rank centers by Net Revenue, Booking Count, ABV, and percentage share of total chain revenue.
3. **Service Category & Top 5 Package Performance:** Compute Net Revenue, Slots Booked, and Average Voucher Discount (%) by `Service_Category`, and list the **Top 5 `Package_Code`s** by Net Revenue.
4. **Monthly Booking Trend & MoM Growth:** Group attended bookings by `Appointment_Month` (`2025-01` to `2025-12`) to compute monthly Net Revenue, Booking Count, and Month-over-Month (MoM) growth (%) via `.pct_change()`.
5. **Day-of-Week & Lead Time Performance:** Analyze Net Revenue, Booking Count, and ABV across `Appointment_DayOfWeek` (Monday–Sunday) and compare performance across the four lead time buckets (`Same-Day`, `Short (1–3 days)`, `Standard (4–7 days)`, `Advance (>7 days)`).
6. **Membership Tier Revenue & Attendance Analysis:** Compare all membership tiers (`Standard`, `Silver`, `Gold`, `Platinum`, plus `WALK-IN`) by Total Attended Bookings, Net Revenue, ABV, and Attendance Rate (Attended ÷ Total Bookings per tier).
7. **Booking Status & Cancellation/No-Show Loss Audit:** Calculate the percentage breakdown of `Booking_Status` (`Attended`, `Cancelled`, `No-Show`, `Rescheduled`) overall and by `Service_Category`, quantifying Gross Revenue lost to cancellations and no-shows.
8. **Lead Time vs. Experience Rating Correlation:** Compute the Pearson correlation (`df['Lead_Time_Days'].corr(df['Experience_Rating'])`) across all attended bookings and summarize mean `Experience_Rating` and booking count across `Lead_Time_Bucket` (`Same-Day`, `Short (1–3 days)`, `Standard (4–7 days)`, `Advance (>7 days)`).
9. **Voucher Discount Tier Booking Elasticity:** Using `Voucher_Tier`, compare Average Slots per Booking and Average Net Revenue per Booking across the four voucher tiers for attended bookings.
10. **Payment Mode Adoption & City Cross-Tabulation:** Calculate booking count, revenue share (%), and ABV by `Payment_Mode`, then produce a normalized `pd.crosstab()` showing payment mode share (%) across each `Center_City`.

---

## 8. BI Layer: Business Intelligence Objectives (`scripts/bi.py`)

Implement all **11 visualization objectives** in `scripts/bi.py` using `matplotlib`. The script reads `data/silver_data.csv` and the gold summaries in `reports/`, then saves each chart as a PNG in the `reports/` folder. Every chart must have a title, labeled axes, readable tick labels, and a clean layout.

| # | Output File | Chart Description |
| :--- | :--- | :--- |
| 1 | `reports/01_kpi_summary.png` | Executive KPI summary card/table image (bookings, slots, gross revenue, voucher discount, net revenue, ABV) |
| 2 | `reports/02_city_revenue.png` | Bar chart of Net Revenue by city with % share labels |
| 3 | `reports/03_service_revenue.png` | Horizontal bar chart of Net Revenue by service category |
| 4 | `reports/04_top5_packages.png` | Bar chart of the Top 5 packages by Net Revenue |
| 5 | `reports/05_monthly_trend.png` | Line chart of monthly Net Revenue with MoM growth annotations |
| 6 | `reports/06_day_and_leadtime.png` | Two-panel chart: Net Revenue by weekday (Monday to Sunday) and by lead time bucket |
| 7 | `reports/07_membership_tier.png` | Bar chart of Net Revenue and Attendance Rate by membership tier |
| 8 | `reports/08_booking_status.png` | Pie or bar chart of booking status distribution |
| 9 | `reports/09_leadtime_vs_rating.png` | Chart of mean Experience Rating by lead time bucket |
| 10 | `reports/10_voucher_tier.png` | Bar chart of Average Net Revenue per Booking by voucher tier |
| 11 | `reports/11_payment_by_city.png` | Stacked bar chart of payment mode share (%) by city |

---

## 9. Final Deliverables Checklist

* Working `bronze.py`, `silver.py`, `gold.py`, and `bi.py` that run end-to-end in order without errors.
* `data/bronze_data.csv` and `data/silver_data.csv` generated by the pipeline.
* Gold summary CSVs and all 11 PNG charts saved in `reports/`.
* `readme.md` covering architecture, setup steps, cleaning rules, enrichment features, CLI flags, key findings, and embedded chart images.
