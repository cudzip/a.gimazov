SELECT
    i.name AS industry_name,
    COUNT(s.startup_id) AS startup_count
FROM industry AS i
LEFT JOIN startup AS s
    ON i.industry_id = s.industry_id
GROUP BY i.industry_id, i.name
HAVING COUNT(s.startup_id) >= 2
ORDER BY startup_count DESC, i.name ASC;
