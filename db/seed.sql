-- Seed data for AI Startup Ecosystem
-- All monetary values are in USD.
-- Run this file once, after schema.sql, in the a.gimazov database.

BEGIN;

-- 1. Industries
INSERT INTO industry (name) VALUES
    ('Healthcare'),
    ('Finance'),
    ('Education'),
    ('Robotics'),
    ('Cybersecurity'),
    ('Agriculture'),
    ('ClimateTech'),
    ('LegalTech'),
    ('Manufacturing'),
    ('Transportation'),
    ('DataInfrastructure'),
    ('SpeechTechnology'),
    ('SmartCities');


-- 2. Founders
INSERT INTO founder (first_name, last_name, email, birth_country) VALUES
    ('Alice',  'Morgan',   'alice.morgan@example.com',   'Ireland'),
    ('Noah',   'Bennett',  'noah.bennett@example.com',   'United States'),
    ('Maya',   'Chen',     'maya.chen@example.com',      'Canada'),
    ('Lukas',  'Weber',    'lukas.weber@example.com',    'Germany'),
    ('Priya',  'Nair',     'priya.nair@example.com',     'India'),
    ('Ethan',  'Brooks',   'ethan.brooks@example.com',   'United Kingdom'),
    ('Sofia',  'Rossi',    'sofia.rossi@example.com',    'Italy'),
    ('Daniel', 'Park',     'daniel.park@example.com',    'South Korea'),
    ('Amara',  'Okafor',   'amara.okafor@example.com',   'Nigeria'),
    ('Lucas',  'Silva',    'lucas.silva@example.com',    'Brazil'),
    ('Hana',   'Suzuki',   'hana.suzuki@example.com',    'Japan'),
    ('Oliver', 'Fischer',  'oliver.fischer@example.com', 'Austria'),
    ('Emma',   'Laurent',  'emma.laurent@example.com',   'France'),
    ('Mateo',  'Garcia',   'mateo.garcia@example.com',   'Spain'),
    ('Freya',  'Nielsen',  'freya.nielsen@example.com',  'Denmark');


-- 3. Investors
INSERT INTO investor (name, investor_type, country) VALUES
    ('Northstar Ventures',       'venture_fund',  'United States'),
    ('Meridian Capital',         'venture_fund',  'United Kingdom'),
    ('Alpine Growth Partners',   'venture_fund',  'Germany'),
    ('Sakura Innovation Fund',   'venture_fund',  'Japan'),
    ('Horizon AI Ventures',      'venture_fund',  'Canada'),
    ('Atlas Early Stage',        'venture_fund',  'Singapore'),
    ('Emma Carter',              'angel_investor','United Kingdom'),
    ('Daniel Kim',               'angel_investor','South Korea'),
    ('Sofia Martinez',           'angel_investor','Spain'),
    ('Oliver Brown',              'angel_investor','United States');


-- 4. Startups
-- IDs are looked up by founder email and industry name; no manual IDs are assumed.
INSERT INTO startup (
    founder_id, industry_id, name, founded_date, city, employee_count, status
)
SELECT
    f.founder_id,
    i.industry_id,
    v.startup_name,
    v.founded_date,
    v.city,
    v.employee_count,
    v.status
FROM (VALUES
    ('alice.morgan@example.com',   'Healthcare',         'Aurora Health AI', DATE '2020-04-15', 'Boston',     38,   'active'),
    ('noah.bennett@example.com',   'Finance',            'LedgerLens',       DATE '2021-06-10', 'London',     26,   'active'),
    ('maya.chen@example.com',      'Education',          'LearnLoop AI',     DATE '2022-02-05', 'Toronto',    19,   'active'),
    ('lukas.weber@example.com',    'Robotics',           'RoboWeave',        DATE '2021-03-20', 'Munich',     54,   'active'),
    ('priya.nair@example.com',     'Cybersecurity',      'ShieldMind',       DATE '2022-09-01', 'Singapore',  31,   'active'),
    ('ethan.brooks@example.com',   'Agriculture',        'AgriSense',        DATE '2020-11-12', 'Amsterdam',  14,   'active'),
    ('sofia.rossi@example.com',    'ClimateTech',        'ClimaForge',       DATE '2023-01-18', 'Copenhagen', 8,    'active'),
    ('daniel.park@example.com',    'LegalTech',          'LexiPilot',        DATE '2021-08-22', 'Dublin',     12,   'active'),
    ('amara.okafor@example.com',   'Manufacturing',      'FactoryMind',     DATE '2019-05-11', 'Stuttgart',  1250, 'active'),
    ('lucas.silva@example.com',    'Transportation',     'TransitIQ',        DATE '2022-07-04', 'Stockholm',  0,    'active'),
    ('hana.suzuki@example.com',    'DataInfrastructure', 'DataHarbor',       DATE '2020-02-09', 'Zurich',     44,   'active'),
    ('oliver.fischer@example.com', 'SpeechTechnology',   'VoiceCraft',       DATE '2019-12-02', 'Seoul',      67,   'active'),
    ('emma.laurent@example.com',   'SmartCities',        'UrbanTwin',        DATE '2024-01-09', 'Helsinki',   5,    'active'),
    ('mateo.garcia@example.com',   'Healthcare',         'NeuroVista',       DATE '2023-03-14', 'New York',   16,   'active'),
    ('freya.nielsen@example.com',  'Manufacturing',      'SupplyPilot',      DATE '2022-05-17', 'Tokyo',      23,   'inactive'),
    ('alice.morgan@example.com',   'Healthcare',         'ClinicFlow AI',    DATE '2021-09-04', 'New York',   22,   'active')
) AS v(founder_email, industry_name, startup_name, founded_date, city, employee_count, status)
JOIN founder AS f ON f.email = v.founder_email
JOIN industry AS i ON i.name = v.industry_name;


-- 5. Funding rounds
-- Each period is [start_date, end_date): start included, end excluded.
-- For the same startup, periods do not overlap (required by EXCLUDE).
INSERT INTO funding_round (
    startup_id, round_type, announced_date, company_valuation, fundraising_period
)
SELECT
    s.startup_id,
    v.round_type,
    v.announced_date,
    v.company_valuation,
    daterange(v.period_start, v.period_end, '[)')
FROM (VALUES
    ('Aurora Health AI', 'seed',     DATE '2022-02-15',  12000000.00::numeric(12,2), DATE '2022-01-01', DATE '2022-04-01'),
    ('Aurora Health AI', 'series_a', DATE '2023-06-12',  45000000.00::numeric(12,2), DATE '2023-05-01', DATE '2023-09-01'),
    ('Aurora Health AI', 'series_b', DATE '2025-02-10', 130000000.00::numeric(12,2), DATE '2025-01-01', DATE '2025-05-01'),
    ('LedgerLens',       'seed',     DATE '2021-04-20',  10000000.00::numeric(12,2), DATE '2021-03-01', DATE '2021-07-01'),
    ('LedgerLens',       'series_a', DATE '2022-05-18',  38000000.00::numeric(12,2), DATE '2022-04-01', DATE '2022-08-01'),
    ('LearnLoop AI',     'seed',     DATE '2022-07-14',   8000000.00::numeric(12,2), DATE '2022-06-01', DATE '2022-09-01'),
    ('LearnLoop AI',     'series_a', DATE '2024-07-08',  32000000.00::numeric(12,2), DATE '2024-06-01', DATE '2024-10-01'),
    ('RoboWeave',        'seed',     DATE '2022-10-05',  15000000.00::numeric(12,2), DATE '2022-09-01', DATE '2022-12-01'),
    ('RoboWeave',        'series_a', DATE '2024-02-19',  60000000.00::numeric(12,2), DATE '2024-01-01', DATE '2024-04-01'),
    ('ShieldMind',       'seed',     DATE '2023-03-10',  11000000.00::numeric(12,2), DATE '2023-02-01', DATE '2023-05-01'),
    ('ShieldMind',       'series_a', DATE '2025-02-03',  48000000.00::numeric(12,2), DATE '2025-01-01', DATE '2025-04-01'),
    ('AgriSense',        'seed',     DATE '2021-08-12',   9000000.00::numeric(12,2), DATE '2021-07-01', DATE '2021-10-01'),
    ('ClimaForge',       'seed',     DATE '2023-05-22',  NULL::numeric(12,2),         DATE '2023-04-01', DATE '2023-07-01'),
    ('LexiPilot',        'seed',     DATE '2022-06-08',   7500000.00::numeric(12,2), DATE '2022-05-01', DATE '2022-08-01'),
    ('FactoryMind',      'seed',     DATE '2020-02-14',  18000000.00::numeric(12,2), DATE '2020-01-01', DATE '2020-04-01'),
    ('FactoryMind',      'series_a', DATE '2022-03-16',  70000000.00::numeric(12,2), DATE '2022-02-01', DATE '2022-06-01'),
    ('TransitIQ',        'seed',     DATE '2023-07-11',   9000000.00::numeric(12,2), DATE '2023-06-01', DATE '2023-09-01'),
    ('DataHarbor',       'seed',     DATE '2022-02-17',  14000000.00::numeric(12,2), DATE '2022-01-01', DATE '2022-04-01'),
    ('VoiceCraft',       'seed',     DATE '2021-11-09',   8000000.00::numeric(12,2), DATE '2021-10-01', DATE '2022-01-01'),
    ('UrbanTwin',        'seed',     DATE '2024-04-18',  10000000.00::numeric(12,2), DATE '2024-03-01', DATE '2024-06-01'),
    ('NeuroVista',       'seed',     DATE '2023-09-20',  16000000.00::numeric(12,2), DATE '2023-08-01', DATE '2023-11-01'),
    ('SupplyPilot',      'seed',     DATE '2022-08-15',  13000000.00::numeric(12,2), DATE '2022-07-01', DATE '2022-10-01'),
    ('ClinicFlow AI',    'seed',     DATE '2022-01-25',  18000000.00::numeric(12,2), DATE '2022-01-01', DATE '2022-04-01')
) AS v(startup_name, round_type, announced_date, company_valuation, period_start, period_end)
JOIN startup AS s ON s.name = v.startup_name;


-- 6. Investments
-- Two investors participate in each round. Amounts are individual contributions.
INSERT INTO investment (investor_id, funding_round_id, amount_invested)
SELECT
    inv.investor_id,
    fr.funding_round_id,
    v.amount_invested
FROM (VALUES
    ('Northstar Ventures',     'Aurora Health AI', 'seed',     DATE '2022-02-15', 1800000.00::numeric(12,2)),
    ('Emma Carter',            'Aurora Health AI', 'seed',     DATE '2022-02-15',  700000.00::numeric(12,2)),
    ('Meridian Capital',       'Aurora Health AI', 'series_a', DATE '2023-06-12', 5500000.00::numeric(12,2)),
    ('Northstar Ventures',     'Aurora Health AI', 'series_a', DATE '2023-06-12', 3500000.00::numeric(12,2)),
    ('Horizon AI Ventures',    'Aurora Health AI', 'series_b', DATE '2025-02-10',12000000.00::numeric(12,2)),
    ('Northstar Ventures',     'Aurora Health AI', 'series_b', DATE '2025-02-10', 8000000.00::numeric(12,2)),

    ('Atlas Early Stage',      'LedgerLens',       'seed',     DATE '2021-04-20', 1200000.00::numeric(12,2)),
    ('Oliver Brown',           'LedgerLens',       'seed',     DATE '2021-04-20',  300000.00::numeric(12,2)),
    ('Meridian Capital',       'LedgerLens',       'series_a', DATE '2022-05-18', 4000000.00::numeric(12,2)),
    ('Alpine Growth Partners', 'LedgerLens',       'series_a', DATE '2022-05-18', 2000000.00::numeric(12,2)),

    ('Sakura Innovation Fund', 'LearnLoop AI',     'seed',     DATE '2022-07-14',  900000.00::numeric(12,2)),
    ('Sofia Martinez',         'LearnLoop AI',     'seed',     DATE '2022-07-14',  250000.00::numeric(12,2)),
    ('Horizon AI Ventures',    'LearnLoop AI',     'series_a', DATE '2024-07-08', 3500000.00::numeric(12,2)),
    ('Sakura Innovation Fund', 'LearnLoop AI',     'series_a', DATE '2024-07-08', 1500000.00::numeric(12,2)),

    ('Alpine Growth Partners', 'RoboWeave',        'seed',     DATE '2022-10-05', 2000000.00::numeric(12,2)),
    ('Daniel Kim',             'RoboWeave',        'seed',     DATE '2022-10-05',  500000.00::numeric(12,2)),
    ('Northstar Ventures',     'RoboWeave',        'series_a', DATE '2024-02-19', 6000000.00::numeric(12,2)),
    ('Alpine Growth Partners', 'RoboWeave',        'series_a', DATE '2024-02-19', 2000000.00::numeric(12,2)),

    ('Atlas Early Stage',      'ShieldMind',       'seed',     DATE '2023-03-10', 1500000.00::numeric(12,2)),
    ('Oliver Brown',           'ShieldMind',       'seed',     DATE '2023-03-10',  400000.00::numeric(12,2)),
    ('Horizon AI Ventures',    'ShieldMind',       'series_a', DATE '2025-02-03', 5000000.00::numeric(12,2)),
    ('Meridian Capital',       'ShieldMind',       'series_a', DATE '2025-02-03', 2000000.00::numeric(12,2)),

    ('Sakura Innovation Fund', 'AgriSense',        'seed',     DATE '2021-08-12', 1100000.00::numeric(12,2)),
    ('Sofia Martinez',         'AgriSense',        'seed',     DATE '2021-08-12',  200000.00::numeric(12,2)),
    ('Alpine Growth Partners', 'ClimaForge',       'seed',     DATE '2023-05-22', 1700000.00::numeric(12,2)),
    ('Daniel Kim',             'ClimaForge',       'seed',     DATE '2023-05-22',  350000.00::numeric(12,2)),
    ('Meridian Capital',       'LexiPilot',        'seed',     DATE '2022-06-08', 1400000.00::numeric(12,2)),
    ('Emma Carter',            'LexiPilot',        'seed',     DATE '2022-06-08',  300000.00::numeric(12,2)),

    ('Northstar Ventures',     'FactoryMind',      'seed',     DATE '2020-02-14', 2000000.00::numeric(12,2)),
    ('Oliver Brown',           'FactoryMind',      'seed',     DATE '2020-02-14',  500000.00::numeric(12,2)),
    ('Atlas Early Stage',      'FactoryMind',      'series_a', DATE '2022-03-16', 4000000.00::numeric(12,2)),
    ('Northstar Ventures',     'FactoryMind',      'series_a', DATE '2022-03-16', 2000000.00::numeric(12,2)),

    ('Horizon AI Ventures',    'TransitIQ',        'seed',     DATE '2023-07-11', 1600000.00::numeric(12,2)),
    ('Daniel Kim',             'TransitIQ',        'seed',     DATE '2023-07-11',  400000.00::numeric(12,2)),
    ('Atlas Early Stage',      'DataHarbor',       'seed',     DATE '2022-02-17', 1300000.00::numeric(12,2)),
    ('Emma Carter',            'DataHarbor',       'seed',     DATE '2022-02-17',  250000.00::numeric(12,2)),
    ('Sakura Innovation Fund', 'VoiceCraft',       'seed',     DATE '2021-11-09', 1000000.00::numeric(12,2)),
    ('Oliver Brown',           'VoiceCraft',       'seed',     DATE '2021-11-09',  250000.00::numeric(12,2)),
    ('Meridian Capital',       'UrbanTwin',        'seed',     DATE '2024-04-18', 1800000.00::numeric(12,2)),
    ('Sofia Martinez',         'UrbanTwin',        'seed',     DATE '2024-04-18',  350000.00::numeric(12,2)),
    ('Horizon AI Ventures',    'NeuroVista',       'seed',     DATE '2023-09-20', 1900000.00::numeric(12,2)),
    ('Emma Carter',            'NeuroVista',       'seed',     DATE '2023-09-20',  400000.00::numeric(12,2)),
    ('Alpine Growth Partners', 'SupplyPilot',      'seed',     DATE '2022-08-15', 1600000.00::numeric(12,2)),
    ('Daniel Kim',             'SupplyPilot',      'seed',     DATE '2022-08-15',  350000.00::numeric(12,2)),
    ('Northstar Ventures',     'ClinicFlow AI',    'seed',     DATE '2022-01-25', 1400000.00::numeric(12,2)),
    ('Emma Carter',            'ClinicFlow AI',    'seed',     DATE '2022-01-25',  300000.00::numeric(12,2))
) AS v(investor_name, startup_name, round_type, announced_date, amount_invested)
JOIN investor AS inv ON inv.name = v.investor_name
JOIN startup AS s ON s.name = v.startup_name
JOIN funding_round AS fr
    ON fr.startup_id = s.startup_id
   AND fr.round_type = v.round_type
   AND fr.announced_date = v.announced_date;

COMMIT;

-- Expected row counts after a successful run:
-- founder: 15, industry: 13, startup: 16, investor: 10,
-- funding_round: 23, investment: 46.
