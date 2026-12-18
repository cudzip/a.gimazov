SELECT
    s.name AS startup_name,
    fr.round_type,
    fr.announced_date,
    COUNT(inv.investment_id) AS investor_count,
    SUM(inv.amount_invested) AS total_raised
FROM funding_round AS fr
JOIN startup AS s
    ON fr.startup_id = s.startup_id
JOIN investment AS inv
    ON fr.funding_round_id = inv.funding_round_id
GROUP BY
    fr.funding_round_id,
    s.name,
    fr.round_type,
    fr.announced_date
ORDER BY fr.announced_date DESC, s.name ASC;
