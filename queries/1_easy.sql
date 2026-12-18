SELECT
    name,
    city,
    employee_count
FROM startup
WHERE employee_count BETWEEN 10 AND 50
ORDER BY employee_count DESC, name ASC;
