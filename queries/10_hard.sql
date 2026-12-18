WITH investor_totals AS (
    SELECT
        i.investor_id,
        i.name,
        SUM(inv.amount_invested) AS total_invested
    FROM investor AS i
    JOIN investment AS inv
        ON inv.investor_id = i.investor_id
    GROUP BY i.investor_id, i.name
)
SELECT
    it.name AS investor_name,
    it.total_invested
FROM investor_totals AS it
LEFT JOIN investor_totals AS better
    ON better.total_invested > it.total_invested
WHERE better.investor_id IS NULL
ORDER BY it.name;
