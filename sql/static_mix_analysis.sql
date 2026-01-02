-- Static Mix Analysis (Currency, Instrument, Business Line)
-- Filter by {{report_date}} in Metabase to see a snapshot

WITH classified_ledger AS (
    SELECT
        *,
        CASE
            WHEN deal_type ILIKE '%Loan%' OR deal_type ILIKE '%Placement%' THEN 'Asset'
            WHEN deal_type ILIKE '%Deposit%' OR deal_type ILIKE '%Borrow%' THEN 'Liability'
            ELSE 'Other'
        END AS side
    FROM tgap_ledger
    WHERE report_date = DATE '2025-12-06' -- Replace with variable {{report_date}} in Metabase
)
SELECT
    side,
    currency,
    instrument,
    category AS business_line,
    SUM(amount) as total_notional,
    COUNT(*) as deal_count
FROM
    classified_ledger
GROUP BY
    side,
    currency,
    instrument,
    category
ORDER BY
    total_notional DESC;
