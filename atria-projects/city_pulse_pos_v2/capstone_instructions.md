# Capstone Project: City Pulse POS: In-Store Checkout & Terminal Analytics

## 1. Project Overview
* **Project Name:** City Pulse POS
* **Industry Domain:** Retail (Multi-City In-Store Point-of-Sale Operations)
* **Primary Technology:** Python (`pandas`, `numpy`, `matplotlib`)
* **Architecture:** Medallion pipeline (Bronze → Silver → Gold → BI)
* **Development Environment:** Visual Studio Code (VS Code)
* **Dataset:** `data/raw_data.csv` (1,235 raw POS receipt records across 5 major cities in 2025)

**Business Context:**
City Pulse POS powers physical checkout lanes and mobile handheld registers across retail stores in **Mumbai, Pune, Bengaluru, Delhi, and Hyderabad**. Store operations exported a full year of register receipt logs (`raw_data.csv`), but barcode scanner double-taps, offline terminal sync delays, and manual cashier overrides introduced data anomalies. Your objective is to build a reproducible, CLI-enabled **Pandas data engineering and store analytics pipeline** in VS Code that cleans the data, enriches it, surfaces store KPIs, and produces chart images for leadership.

**Pipeline Layers:**

| Layer | Script | Purpose | Reads | Writes |
| :--- | :--- | :--- | :--- | :--- |
| Bronze | `scripts/bronze.py` | Data cleaning | `data/raw_data.csv` | `data/bronze_data.csv` |
| Silver | `scripts/silver.py` | Data enrichment | `data/bronze_data.csv` | `data/silver_data.csv` |
| Gold | `scripts/gold.py` | Store KPIs (supports `--city`) | `data/silver_data.csv` | `reports/gold_*.csv` |
| BI | `scripts/bi.py` | Business intelligence (charts) | `data/silver_data.csv`, `reports/gold_*.csv` | `reports/*.png` |

---

## 2. Required Project Structure
Create the following exact directory and file hierarchy in your VS Code workspace before writing code:

```text
city-pulse-pos/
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
1. Create a folder named `city-pulse-pos` and place the provided `raw_data.csv` inside `city-pulse-pos/data/`.
2. Open VS Code, go to **File > Open Folder...**, and open `city-pulse-pos`.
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

echo "Initializing City Pulse POS workspace..."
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
3. Create `readme.md` documenting your architecture, cleaning rules, enrichment features, CLI flags, store performance findings, and embedded chart images from `reports/`.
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
| `Receipt_ID` | `str` | Unique POS receipt identifier (`RCP-20001` onward); contains exact duplicates and duplicate receipt IDs. |
| `Txn_Date` | `datetime64` | Transaction date in 2025; mixed formats (`YYYY-MM-DD`, `DD/MM/YYYY`, `Mon DD, YYYY`, `YYYY/MM/DD`), nulls, and invalid dates (`2025-02-30`, `2025-13-45`, `INVALID_DATE`). |
| `Store_City` | `str` | Retail store city; inconsistent casing, spaces, and typos (`Mumabi`, `Bangalore`, `New Delhi`, `hyd`). |
| `Store_Region` | `str` | Geographic region (`West`, `South`, `North`); ~8% missing values. |
| `Register_ID` | `str` | Checkout terminal ID (`POS-01` to `POS-08`); extra spaces and nulls representing roving handheld terminals. |
| `Shift_Name` | `str` | Store shift (`Morning`, `Afternoon`, `Evening`, `Weekend-Peak`); casing/spacing issues and nulls. |
| `Department` | `str` | Store department (`Electronics`, `Apparel`, `Fresh Produce`, `Home Goods`, `Personal Care`); inconsistent casing/spacing. |
| `Item_SKU` | `str` | Product barcode SKU (e.g., `POS-EL-101`). |
| `Units_Sold` | `int` | Quantity scanned; includes negative returns, zeros, text numbers (`two`, `three`), padded values, and scanner errors (`500`, `999`). |
| `Unit_Price` | `float` | Shelf price in USD; includes `$` signs, padding, negative entries, and missing values. |
| `Promo_Discount` | `float` | Coupon/promo discount; mixed formats (`0.15`, `15%`, `10`), invalid values (`-0.1`, `99`, `150`), and nulls. |
| `Tender_Type` | `str` | Payment tender (`UPI`, `Credit Card`, `Debit Card`, `Store Wallet`, `Cash`); abbreviations (`CC`, `DC`, `Wallet`), mixed case, and nulls. |
| `Receipt_Status` | `str` | Receipt state (`Settled`, `Refunded`, `Voided`, `Hold`); inconsistent casing. |
| `Cashier_Rating` | `float` | Pin-pad touchscreen rating (`1.0` to `5.0`); includes nulls and out-of-range values (`0.0`, `-1.0`, `6.5`, `7.5`). |
| `Checkout_Seconds` | `int` | Cashier scan-to-receipt duration in seconds; includes `' sec'` suffixes, negative values (`-15`), and nulls. |

---

## 5. Bronze Layer: Data Cleaning Objectives (`scripts/bronze.py`)

Implement all **10 cleaning objectives** in `scripts/bronze.py` using `pandas`. The script reads `data/raw_data.csv` and saves the cleaned output to `data/bronze_data.csv`.

1. **Receipt Deduplication:** Remove exact duplicate rows (`drop_duplicates()`) and resolve duplicate `Receipt_ID` entries by keeping the first valid receipt.
2. **Whitespace & Text Standardization:** Strip leading/trailing spaces across all string columns and convert `Shift_Name`, `Department`, and `Receipt_Status` to `Title Case` (preserving `'Weekend-Peak'`). Standardize `Tender_Type` abbreviations (`'cc'`/`'credit card'` → `'Credit Card'`, `'dc'` → `'Debit Card'`, `'wallet'` → `'Store Wallet'`, `'upi'` → `'UPI'`, `'cash'` → `'Cash'`, and nulls → `'Unknown'`).
3. **Store City Normalization:** Map all spelling variants and typos in `Store_City` to 5 canonical city names: `'Mumbai'` (`'Mumabi'`), `'Pune'`, `'Bengaluru'` (`'Bangalore'`), `'Delhi'` (`'New Delhi'`), and `'Hyderabad'` (`'hyd'`).
4. **Multi-Format Date Parsing:** Parse `Txn_Date` across mixed date formats (`pd.to_datetime(..., format='mixed', dayfirst=True, errors='coerce')`) and drop rows with `NaT`.
5. **Numeric String Sanitization:** Map text numbers in `Units_Sold` (`'two'` → `2`, `'three'` → `3`); strip `$` and `,` from `Unit_Price`; strip `' sec'` suffixes from `Checkout_Seconds`; coerce all three columns to numeric types.
6. **Promo Discount Normalization:** Normalize `Promo_Discount` into clean decimals (`0.0` to `0.80`) by parsing `%` strings (`'15%'` → `0.15`), scaling whole numbers (`10` → `0.10`), filling nulls with `0.0`, and resetting out-of-bounds values (`< 0` or `> 0.80`) to `0.0`.
7. **Domain-Driven Imputation:** Impute missing `Store_Region` from `Store_City` (`Mumbai`/`Pune` → `'West'`, `Bengaluru`/`Hyderabad` → `'South'`, `Delhi` → `'North'`); fill missing `Register_ID` with `'MOBILE-POS'`; fill missing `Shift_Name` with `'Afternoon'`; replace `Unit_Price <= 0` with `NaN` and impute using the median `Unit_Price` per `Item_SKU`.
8. **Units & Checkout Duration Outlier Filtering:** Drop rows where `Units_Sold <= 0` or `Units_Sold > 100` and cast `Units_Sold` to `int`; replace negative `Checkout_Seconds` (`< 0`) with `NaN` and impute with the column median (`int`).
9. **Cashier Rating Validation & Imputation:** Set out-of-range `Cashier_Rating` values (`< 1.0` or `> 5.0`) to `NaN`, then impute missing ratings using the median rating grouped by `Department` (rounded to 1 decimal place).
10. **Verification & Clean Export:** Assert zero remaining null values, print a row-audit log (row counts before and after each step), and export to `data/bronze_data.csv`.

---

## 6. Silver Layer: Data Enrichment Objectives (`scripts/silver.py`)

Implement all **7 enrichment objectives** in `scripts/silver.py` using `pandas`. The script reads `data/bronze_data.csv` and saves the enriched output to `data/silver_data.csv`.

1. **Sales Features:** Create `Gross_Sales` (`Units_Sold * Unit_Price`), `Net_Sales` (`Gross_Sales * (1 - Promo_Discount)`), and `Promo_Amount` (`Gross_Sales - Net_Sales`).
2. **Calendar Features:** Create `Txn_Month` (`YYYY-MM`), `Txn_DayOfWeek` (day name), and `Is_Weekend` (`True` for Saturday/Sunday).
3. **Promo Tier Feature:** Create `Promo_Tier` with four labels: `0% (Full Price)`, `1%–10% (Low)`, `11%–20% (Medium)`, and `>20% (Deep)`.
4. **Checkout Speed Feature:** Create `Checkout_Speed_Bucket` with four labels: `<=30s`, `31-60s`, `61-120s`, and `>120s`.
5. **Terminal Flag:** Create `Is_Mobile_POS` (`True` where `Register_ID == 'MOBILE-POS'`).
6. **Sales Loss Feature:** Create `Sales_Lost` equal to `Gross_Sales` for `Refunded` and `Voided` receipts, and `0` otherwise.
7. **Verification & Enriched Export:** Assert zero null values, round all monetary columns to 2 decimal places, print the final column list and shape, and export to `data/silver_data.csv`.

---

## 7. Gold Layer: Business Analysis Objectives (`scripts/gold.py`)

Implement all **10 analytical objectives** in `scripts/gold.py` using `pandas` (supporting `--city` CLI filtering via `argparse`, defaulting to `'ALL'`). The script reads `data/silver_data.csv`, prints formatted tables to the console, and exports each summary as a CSV to `reports/` (for example `reports/gold_city_leaderboard.csv`).

1. **Executive POS Topline KPIs:** Filter for `'Settled'` receipts and compute Total Settled Receipts, Total Units Sold, Gross Sales, Total Promo Discount, Net Sales, and Average Basket Value (ABV).
2. **City & Region Sales Leaderboard:** Aggregate settled receipts by `Store_Region` and `Store_City` to rank stores by Net Sales, Receipt Count, ABV, and percentage share of total chain sales.
3. **Department & Top 5 SKU Performance:** Compute Net Sales, Units Sold, and Average Promo Discount (%) by `Department`, and list the **Top 5 `Item_SKU`s** by Net Sales.
4. **Monthly POS Sales Trend & MoM Growth:** Group settled receipts by `Txn_Month` (`2025-01` to `2025-12`) to compute monthly Net Sales, Receipt Count, and Month-over-Month (MoM) growth (%) via `.pct_change()`.
5. **Day-of-Week & Shift Performance:** Analyze Net Sales, Receipt Count, and ABV across `Txn_DayOfWeek` (Monday–Sunday) and compare performance across the four store shifts (`Morning`, `Afternoon`, `Evening`, `Weekend-Peak`).
6. **Register Utilization & Terminal Throughput:** Compare all checkout registers (`POS-01` through `POS-08` plus `MOBILE-POS`) by Total Settled Receipts, Net Sales, and Median `Checkout_Seconds`.
7. **Receipt Status & Void/Refund Loss Audit:** Calculate the percentage breakdown of `Receipt_Status` (`Settled`, `Refunded`, `Voided`, `Hold`) overall and by `Department`, quantifying Gross Sales lost to refunds and voids.
8. **Checkout Speed vs. Cashier Rating Correlation:** Compute the Pearson correlation (`df['Checkout_Seconds'].corr(df['Cashier_Rating'])`) across all receipts and summarize mean `Cashier_Rating` and receipt count across `Checkout_Speed_Bucket` (`<=30s`, `31-60s`, `61-120s`, `>120s`).
9. **Promo Discount Tier Basket Elasticity:** Using `Promo_Tier`, compare Average Units per Basket and Average Net Sales per Basket across the four promo tiers for settled receipts.
10. **Tender Type Adoption & City Cross-Tabulation:** Calculate receipt count, sales share (%), and ABV by `Tender_Type`, then produce a normalized `pd.crosstab()` showing tender type share (%) across each `Store_City`.

---

## 8. BI Layer: Business Intelligence Objectives (`scripts/bi.py`)

Implement all **11 visualization objectives** in `scripts/bi.py` using `matplotlib`. The script reads `data/silver_data.csv` and the gold summaries in `reports/`, then saves each chart as a PNG in the `reports/` folder. Every chart must have a title, labeled axes, readable tick labels, and a clean layout.

| # | Output File | Chart Description |
| :--- | :--- | :--- |
| 1 | `reports/01_kpi_summary.png` | Executive KPI summary card/table image (receipts, units, gross sales, promo discount, net sales, ABV) |
| 2 | `reports/02_city_sales.png` | Bar chart of Net Sales by city with % share labels |
| 3 | `reports/03_department_sales.png` | Horizontal bar chart of Net Sales by department |
| 4 | `reports/04_top5_skus.png` | Bar chart of the Top 5 SKUs by Net Sales |
| 5 | `reports/05_monthly_trend.png` | Line chart of monthly Net Sales with MoM growth annotations |
| 6 | `reports/06_day_and_shift.png` | Two-panel chart: Net Sales by weekday (Monday to Sunday) and by store shift |
| 7 | `reports/07_register_utilization.png` | Bar chart of settled receipts and median checkout seconds by register |
| 8 | `reports/08_receipt_status.png` | Pie or bar chart of receipt status distribution |
| 9 | `reports/09_speed_vs_rating.png` | Chart of mean Cashier Rating by checkout speed bucket |
| 10 | `reports/10_promo_tier.png` | Bar chart of Average Net Sales per Basket by promo tier |
| 11 | `reports/11_tender_by_city.png` | Stacked bar chart of tender type share (%) by city |

---

## 9. Final Deliverables Checklist

* Working `bronze.py`, `silver.py`, `gold.py`, and `bi.py` that run end-to-end in order without errors.
* `data/bronze_data.csv` and `data/silver_data.csv` generated by the pipeline.
* Gold summary CSVs and all 11 PNG charts saved in `reports/`.
* `readme.md` covering architecture, setup steps, cleaning rules, enrichment features, CLI flags, key findings, and embedded chart images.