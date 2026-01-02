-- Calculate Weighted Average Remaining Tenor (average days to maturity)
-- Evolution over time (grouped by Report Date) for Assets vs Liabilities

WITH categorized_deals AS (
    SELECT
        report_date,
        deal_type,
        amount,
        maturity_date,
        -- Calculate remaining days. Ensure no negative days for matured deals if included.
        -- Explicitly casting to integer if necessary, usually date - date = integer in Postgres
        (maturity_date - report_date) AS remaining_days,
        CASE
            -- Adjust these categories based on your specific business logic
            WHEN deal_type ILIKE '%Loan%' OR deal_type ILIKE '%Placement%' THEN 'Asset'
            WHEN deal_type ILIKE '%Deposit%' OR deal_type ILIKE '%Borrow%' THEN 'Liability'
            ELSE 'Other'
        END AS side
    FROM
        tgap_ledger
    WHERE
        maturity_date >= report_date -- Filter out deals that have already matured relative to the report date
)
SELECT
    report_date,
    side,
    -- Weighted Average Calculation: Sum(Amount * Tenor) / Sum(Amount)
    ROUND(SUM(amount * remaining_days) / NULLIF(SUM(amount), 0), 2) AS weighted_avg_tenor_days,
    -- Optional: distinct count of deals or total volume for context
    COUNT(*) as deal_count,
    SUM(amount) as total_notional
FROM
    categorized_deals
GROUP BY
    report_date,
    side
ORDER BY
    report_date DESC,
    side;
