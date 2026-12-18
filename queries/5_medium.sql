SELECT
    s.name AS startup_name,
    f.first_name,
    f.last_name,
    i.name AS industry_name,
    s.city
FROM startup AS s
JOIN founder AS f
    ON s.founder_id = f.founder_id
JOIN industry AS i
    ON s.industry_id = i.industry_id
ORDER BY s.name ASC;
