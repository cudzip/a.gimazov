WITH round_totals AS (
    SELECT
        fr.funding_round_id,
        i.industry_id,
        i.name AS industry_name,
        SUM(inv.amount_invested) AS total_raised
    FROM funding_round AS fr
    JOIN startup AS s ON s.startup_id = fr.startup_id
    JOIN industry AS i ON i.industry_id = s.industry_id
    JOIN investment AS inv ON inv.funding_round_id = fr.funding_round_id
    GROUP BY fr.funding_round_id, i.industry_id, i.name
)
SELECT
    RANK() OVER (ORDER BY AVG(total_raised) DESC) AS place,
    industry_name,
    COUNT(*) AS round_count,
    ROUND(AVG(total_raised), 2) AS avg_round_amount
FROM round_totals
GROUP BY industry_id, industry_name
HAVING COUNT(*) >= 2
ORDER BY place, industry_name;
