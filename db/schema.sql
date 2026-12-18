-- Расширение для поддержки EXCLUDE с обычными числовыми ключами
CREATE EXTENSION IF NOT EXISTS btree_gist;


-- Основатели - founder
CREATE TABLE founder (
    founder_id bigint GENERATED ALWAYS AS IDENTITY,
    first_name text NOT NULL,
    last_name text NOT NULL,
    email text NOT NULL,
    birth_country text NOT NULL,

    CONSTRAINT pk_founder PRIMARY KEY (founder_id),
    CONSTRAINT uq_founder_email UNIQUE (email),
    CONSTRAINT ck_founder_email CHECK (email ~ '^[^@]+@[^@]+$')
);


-- Отрасли - industry
CREATE TABLE industry (
    industry_id bigint GENERATED ALWAYS AS IDENTITY,
    name text NOT NULL,

    CONSTRAINT pk_industry PRIMARY KEY (industry_id),
    CONSTRAINT uq_industry_name UNIQUE (name)
);


-- Стартапы - startup
CREATE TABLE startup (
    startup_id bigint GENERATED ALWAYS AS IDENTITY,
    founder_id bigint NOT NULL,
    industry_id bigint NOT NULL,
    name text NOT NULL,
    founded_date date NOT NULL,
    city text NOT NULL,
    employee_count integer NOT NULL,
    status text NOT NULL,

    CONSTRAINT pk_startup PRIMARY KEY (startup_id),

    CONSTRAINT fk_startup_founder
        FOREIGN KEY (founder_id)
        REFERENCES founder (founder_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_startup_industry
        FOREIGN KEY (industry_id)
        REFERENCES industry (industry_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT ck_startup_employee_count
        CHECK (employee_count >= 0),

    CONSTRAINT ck_startup_status
        CHECK (status IN ('active', 'inactive'))
);


-- Индексы для FK startup
CREATE INDEX ix_startup_founder_id
    ON startup (founder_id);

CREATE INDEX ix_startup_industry_id
    ON startup (industry_id);


-- Инвесторы - investor
CREATE TABLE investor (
    investor_id bigint GENERATED ALWAYS AS IDENTITY,
    name text NOT NULL,
    investor_type text NOT NULL,
    country text NOT NULL,

    CONSTRAINT pk_investor PRIMARY KEY (investor_id),

    CONSTRAINT ck_investor_investor_type
        CHECK (investor_type in ('venture_fund', 'angel_investor'))
);


-- Раунды - funding_round
CREATE TABLE funding_round (
    funding_round_id bigint GENERATED ALWAYS AS IDENTITY,
    startup_id bigint NOT NULL,
    round_type text NOT NULL,
    announced_date date NOT NULL,
    company_valuation numeric(12, 2),
    fundraising_period daterange NOT NULL,

    CONSTRAINT pk_funding_round PRIMARY KEY (funding_round_id),

    CONSTRAINT fk_funding_round_startup
        FOREIGN KEY (startup_id)
        REFERENCES startup (startup_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT ck_funding_round_type
        CHECK (round_type in ('seed', 'series_a', 'series_b')),

    CONSTRAINT ex_funding_round_no_overlap
        EXCLUDE USING gist (
            startup_id WITH =,
            fundraising_period WITH &&
        ),

    CONSTRAINT ck_funding_round_company_valuation
        CHECK (company_valuation > 0),

    CONSTRAINT ck_funding_round_period
        CHECK (NOT isempty(fundraising_period))
);


-- Инвестиции - investment
CREATE TABLE investment (
    investment_id bigint GENERATED ALWAYS AS IDENTITY,
    investor_id bigint NOT NULL,
    funding_round_id bigint NOT NULL,
    amount_invested numeric(12, 2) NOT NULL,

    CONSTRAINT pk_investment PRIMARY KEY (investment_id),

    CONSTRAINT fk_investment_investor
        FOREIGN KEY (investor_id)
        REFERENCES investor (investor_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_investment_funding_round
        FOREIGN KEY (funding_round_id)
        REFERENCES funding_round (funding_round_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT uq_investment_investor_funding_round
        UNIQUE (investor_id, funding_round_id),

    CONSTRAINT ck_investment_amount
        CHECK (amount_invested > 0)
);


-- Индекс для FK funding_round_id
CREATE INDEX ix_investment_funding_round_id
    ON investment (funding_round_id);
