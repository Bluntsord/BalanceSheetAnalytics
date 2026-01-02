-- Maturity Profile (Next 30 Days)
-- Snapshot view based on a Report Date

WITH active_deals AS (
    SELECT
        *,
        CASE
            WHEN deal_type ILIKE '%Loan%' OR deal_type ILIKE '%Placement%' THEN 'Asset'
            WHEN deal_type ILIKE '%Deposit%' OR deal_type ILIKE '%Borrow%' THEN 'Liability'
            ELSE 'Other'
        END AS side
    FROM tgap_ledger
    WHERE report_date = DATE '2025-12-06' -- Replace with {{report_date}}
      AND maturity_date > report_date
),
stats AS (
    SELECT
        side,
        SUM(amount) AS total_outstanding,
        SUM(CASE WHEN maturity_date <= report_date + INTERVAL '30 days' THEN amount ELSE 0 END) AS maturing_30d,
        SUM(CASE WHEN side = 'Liability' AND maturity_date <= report_date + INTERVAL '30 days' THEN amount ELSE 0 END) AS outflows_30d -- Strictly liability maturities
    FROM
        active_deals
    GROUP BY
        side
)
SELECT
    side,
    total_outstanding,
    maturing_30d,
    ROUND((maturing_30d / NULLIF(total_outstanding, 0)) * 100, 2) AS pct_maturing_30d
FROM
    stats;
