-- Balance Sheet Evolution (Notional, Rates)
-- Grouped by Report Date to show trends

WITH classified_ledger AS (
    SELECT
        report_date,
        amount,
        rate,
        CASE
            WHEN deal_type ILIKE '%Loan%' OR deal_type ILIKE '%Placement%' THEN 'Asset'
            WHEN deal_type ILIKE '%Deposit%' OR deal_type ILIKE '%Borrow%' THEN 'Liability'
            ELSE 'Other'
        END AS side
    FROM tgap_ledger
)
SELECT
    report_date,
    side,
    SUM(amount) AS total_outstanding,
    -- Weighted Average Rate: Sum(Amount * Rate) / Sum(Amount)
    ROUND(SUM(amount * rate) / NULLIF(SUM(amount), 0), 4) AS weighted_avg_rate
FROM
    classified_ledger
GROUP BY
    report_date,
    side
ORDER BY
    report_date,
    side;
