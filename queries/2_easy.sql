SELECT
    funding_round_id,
    startup_id,
    round_type,
    announced_date,
    company_valuation
FROM funding_round
ORDER BY announced_date DESC, funding_round_id ASC
LIMIT 5;
