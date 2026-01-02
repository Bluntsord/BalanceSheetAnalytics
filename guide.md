# Metabase Login Guide

**URL**: [bluntsord.online](http://bluntsord.online)

## Credentials

*   **Username**: *[yijhug@gmail.com]*
*   **Password**: `z9HDyK-qcm3iSd`

## Instructions

1.  Navigate to [bluntsord.online](http://bluntsord.online).
2.  Enter the email address in the login field.
3.  Enter the password `z9HDyK-qcm3iSd`.
4.  Click to sign in.

# Populate Database

To ingest CSV files from `Data/csv_files/` into the database, ensure your IP is allowlisted and run:
This should populate all the files from csv_files into the respective database tables
```bash
.venv/bin/python populate_db.py
```

# Metabase Visualization Guide

Here is how to create the dashboard for your Balance Sheet Analysis using the SQL queries provided in the `sql/` folder.

## 1. Static View (Snapshot Analysis)

To analyze a specific date (e.g., today's report), use the **Filter** feature in Metabase or hardcode the date in the query.

### A. Currency, Instrument, & Business Line Mix
*   **Query**: `sql/static_mix_analysis.sql`
*   **Visualization**: **Pie Chart** or **Bar Chart**.
*   **Settings**:
    *   **Dimension**: Select `currency`, `instrument`, or `business_line` depending on what you want to see.
    *   **Measure**: `total_notional`.
    *   **Filter**: Add a filter for `side` (Asset vs Liability) to see the mix for each side separately.

### B. Outstanding Notional (KPIs)
*   **Query**: `sql/static_mix_analysis.sql`
*   **Visualization**: **Number**.
*   **Settings**: Sum `total_notional`. Group by `side` to see total Assets vs Liabilities side-by-side.

### C. Liquidity Risk (% Maturities in 30 Days)
*   **Query**: `sql/maturity_profile_30d.sql`
*   **Visualization**: **Number** or **Gauge**.
*   **Settings**: Display `pct_maturing_30d` for Assets and Liabilities.

## 2. Evolution Over Time

### A. Outstanding Notional Evolution
*   **Query**: `sql/evolution_notional_rate.sql`
*   **Visualization**: **Line Chart** or **Stacked Bar Chart**.
*   **Settings**:
    *   **X-axis**: `report_date`
    *   **Y-axis**: `total_outstanding`
    *   **Series (Breakout)**: `side` (to compare Assets vs Liabilities over time).

### B. Weighted Average Rate Evolution
*   **Query**: `sql/evolution_notional_rate.sql`
*   **Visualization**: **Line Chart**.
*   **Settings**:
    *   **X-axis**: `report_date`
    *   **Y-axis**: `weighted_avg_rate`
    *   **Series**: `side`.

### C. Weighted Average Remaining Tenor
*   **Query**: `sql/weighted_avg_tenor.sql`
*   **Visualization**: **Line Chart**.
*   **Settings**:
    *   **X-axis**: `report_date`
    *   **Y-axis**: `weighted_avg_tenor_days`
    *   **Series**: `side`.



