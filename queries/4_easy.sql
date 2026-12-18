SELECT
    COUNT(*) AS investment_count,
    SUM(amount_invested) AS total_amount,
    AVG(amount_invested) AS average_amount,
    MIN(amount_invested) AS min_amount,
    MAX(amount_invested) AS max_amount
FROM investment;
