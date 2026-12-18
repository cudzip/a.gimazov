SELECT
    i.name AS industry_name,
    RANK() OVER (
        PARTITION BY i.industry_id
        ORDER BY SUM(inv.amount_invested) DESC
    ) AS place,
    s.name AS startup_name,
    SUM(inv.amount_invested) AS total_raised
FROM industry AS i
JOIN startup AS s
    ON s.industry_id = i.industry_id
JOIN funding_round AS fr
    ON fr.startup_id = s.startup_id
JOIN investment AS inv
    ON inv.funding_round_id = fr.funding_round_id
GROUP BY i.industry_id, i.name, s.startup_id, s.name
ORDER BY i.name, place, s.name;
