--
-- PostgreSQL database dump
--

\restrict suKcSR3z2hEII2xrY2aDyodsgpabR4Z1UFN6UxR1Be9aCbQmm2qwS0yAIbjFtNh

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE IF EXISTS "a.gimazov";
--
-- Name: a.gimazov; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE "a.gimazov" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C.UTF-8';


\unrestrict suKcSR3z2hEII2xrY2aDyodsgpabR4Z1UFN6UxR1Be9aCbQmm2qwS0yAIbjFtNh
\connect "a.gimazov"
\restrict suKcSR3z2hEII2xrY2aDyodsgpabR4Z1UFN6UxR1Be9aCbQmm2qwS0yAIbjFtNh

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: founder; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.founder (
    founder_id bigint NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    email text NOT NULL,
    birth_country text NOT NULL,
    CONSTRAINT ck_founder_email CHECK ((email ~ '^[^@]+@[^@]+$'::text))
);


--
-- Name: founder_founder_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.founder ALTER COLUMN founder_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.founder_founder_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: funding_round; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.funding_round (
    funding_round_id bigint NOT NULL,
    startup_id bigint NOT NULL,
    round_type text NOT NULL,
    announced_date date NOT NULL,
    company_valuation numeric(12,2),
    fundraising_period daterange NOT NULL,
    CONSTRAINT ck_funding_round_company_valuation CHECK ((company_valuation > (0)::numeric)),
    CONSTRAINT ck_funding_round_period CHECK ((NOT isempty(fundraising_period))),
    CONSTRAINT ck_funding_round_type CHECK ((round_type = ANY (ARRAY['seed'::text, 'series_a'::text, 'series_b'::text])))
);


--
-- Name: funding_round_funding_round_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.funding_round ALTER COLUMN funding_round_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.funding_round_funding_round_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: industry; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.industry (
    industry_id bigint NOT NULL,
    name text NOT NULL
);


--
-- Name: industry_industry_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.industry ALTER COLUMN industry_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.industry_industry_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: investment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.investment (
    investment_id bigint NOT NULL,
    investor_id bigint NOT NULL,
    funding_round_id bigint NOT NULL,
    amount_invested numeric(12,2) NOT NULL,
    CONSTRAINT ck_investment_amount CHECK ((amount_invested > (0)::numeric))
);


--
-- Name: investment_investment_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.investment ALTER COLUMN investment_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.investment_investment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: investor; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.investor (
    investor_id bigint NOT NULL,
    name text NOT NULL,
    investor_type text NOT NULL,
    country text NOT NULL,
    CONSTRAINT ck_investor_investor_type CHECK ((investor_type = ANY (ARRAY['venture_fund'::text, 'angel_investor'::text])))
);


--
-- Name: investor_investor_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.investor ALTER COLUMN investor_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.investor_investor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: startup; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.startup (
    startup_id bigint NOT NULL,
    founder_id bigint NOT NULL,
    industry_id bigint NOT NULL,
    name text NOT NULL,
    founded_date date NOT NULL,
    city text NOT NULL,
    employee_count integer NOT NULL,
    status text NOT NULL,
    CONSTRAINT ck_startup_employee_count CHECK ((employee_count >= 0)),
    CONSTRAINT ck_startup_status CHECK ((status = ANY (ARRAY['active'::text, 'inactive'::text])))
);


--
-- Name: startup_startup_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.startup ALTER COLUMN startup_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.startup_startup_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: founder; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.founder (founder_id, first_name, last_name, email, birth_country) FROM stdin;
1	Alice	Morgan	alice.morgan@example.com	Ireland
2	Noah	Bennett	noah.bennett@example.com	United States
3	Maya	Chen	maya.chen@example.com	Canada
4	Lukas	Weber	lukas.weber@example.com	Germany
5	Priya	Nair	priya.nair@example.com	India
6	Ethan	Brooks	ethan.brooks@example.com	United Kingdom
7	Sofia	Rossi	sofia.rossi@example.com	Italy
8	Daniel	Park	daniel.park@example.com	South Korea
9	Amara	Okafor	amara.okafor@example.com	Nigeria
10	Lucas	Silva	lucas.silva@example.com	Brazil
11	Hana	Suzuki	hana.suzuki@example.com	Japan
12	Oliver	Fischer	oliver.fischer@example.com	Austria
13	Emma	Laurent	emma.laurent@example.com	France
14	Mateo	Garcia	mateo.garcia@example.com	Spain
15	Freya	Nielsen	freya.nielsen@example.com	Denmark
\.


--
-- Data for Name: funding_round; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.funding_round (funding_round_id, startup_id, round_type, announced_date, company_valuation, fundraising_period) FROM stdin;
1	1	seed	2023-09-20	16000000.00	[2023-08-01,2023-11-01)
2	2	series_b	2025-02-10	130000000.00	[2025-01-01,2025-05-01)
3	2	series_a	2023-06-12	45000000.00	[2023-05-01,2023-09-01)
4	2	seed	2022-02-15	12000000.00	[2022-01-01,2022-04-01)
5	3	seed	2022-01-25	18000000.00	[2022-01-01,2022-04-01)
6	4	series_a	2022-05-18	38000000.00	[2022-04-01,2022-08-01)
7	4	seed	2021-04-20	10000000.00	[2021-03-01,2021-07-01)
8	5	series_a	2024-07-08	32000000.00	[2024-06-01,2024-10-01)
9	5	seed	2022-07-14	8000000.00	[2022-06-01,2022-09-01)
10	6	series_a	2024-02-19	60000000.00	[2024-01-01,2024-04-01)
11	6	seed	2022-10-05	15000000.00	[2022-09-01,2022-12-01)
12	7	series_a	2025-02-03	48000000.00	[2025-01-01,2025-04-01)
13	7	seed	2023-03-10	11000000.00	[2023-02-01,2023-05-01)
14	8	seed	2021-08-12	9000000.00	[2021-07-01,2021-10-01)
15	9	seed	2023-05-22	\N	[2023-04-01,2023-07-01)
16	10	seed	2022-06-08	7500000.00	[2022-05-01,2022-08-01)
17	11	seed	2022-08-15	13000000.00	[2022-07-01,2022-10-01)
18	12	series_a	2022-03-16	70000000.00	[2022-02-01,2022-06-01)
19	12	seed	2020-02-14	18000000.00	[2020-01-01,2020-04-01)
20	13	seed	2023-07-11	9000000.00	[2023-06-01,2023-09-01)
21	14	seed	2022-02-17	14000000.00	[2022-01-01,2022-04-01)
22	15	seed	2021-11-09	8000000.00	[2021-10-01,2022-01-01)
23	16	seed	2024-04-18	10000000.00	[2024-03-01,2024-06-01)
\.


--
-- Data for Name: industry; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.industry (industry_id, name) FROM stdin;
1	Healthcare
2	Finance
3	Education
4	Robotics
5	Cybersecurity
6	Agriculture
7	ClimateTech
8	LegalTech
9	Manufacturing
10	Transportation
11	DataInfrastructure
12	SpeechTechnology
13	SmartCities
\.


--
-- Data for Name: investment; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.investment (investment_id, investor_id, funding_round_id, amount_invested) FROM stdin;
1	1	19	2000000.00
2	1	18	2000000.00
3	1	10	6000000.00
4	1	5	1400000.00
5	1	4	1800000.00
6	1	3	3500000.00
7	1	2	8000000.00
8	2	23	1800000.00
9	2	16	1400000.00
10	2	12	2000000.00
11	2	6	4000000.00
12	2	3	5500000.00
13	3	17	1600000.00
14	3	15	1700000.00
15	3	11	2000000.00
16	3	10	2000000.00
17	3	6	2000000.00
18	4	22	1000000.00
19	4	14	1100000.00
20	4	9	900000.00
21	4	8	1500000.00
22	5	20	1600000.00
23	5	12	5000000.00
24	5	8	3500000.00
25	5	2	12000000.00
26	5	1	1900000.00
27	6	21	1300000.00
28	6	18	4000000.00
29	6	13	1500000.00
30	6	7	1200000.00
31	7	21	250000.00
32	7	16	300000.00
33	7	5	300000.00
34	7	4	700000.00
35	7	1	400000.00
36	8	20	400000.00
37	8	17	350000.00
38	8	15	350000.00
39	8	11	500000.00
40	9	23	350000.00
41	9	14	200000.00
42	9	9	250000.00
43	10	22	250000.00
44	10	19	500000.00
45	10	13	400000.00
46	10	7	300000.00
\.


--
-- Data for Name: investor; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.investor (investor_id, name, investor_type, country) FROM stdin;
1	Northstar Ventures	venture_fund	United States
2	Meridian Capital	venture_fund	United Kingdom
3	Alpine Growth Partners	venture_fund	Germany
4	Sakura Innovation Fund	venture_fund	Japan
5	Horizon AI Ventures	venture_fund	Canada
6	Atlas Early Stage	venture_fund	Singapore
7	Emma Carter	angel_investor	United Kingdom
8	Daniel Kim	angel_investor	South Korea
9	Sofia Martinez	angel_investor	Spain
10	Oliver Brown	angel_investor	United States
\.


--
-- Data for Name: startup; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.startup (startup_id, founder_id, industry_id, name, founded_date, city, employee_count, status) FROM stdin;
1	14	1	NeuroVista	2023-03-14	New York	16	active
2	1	1	Aurora Health AI	2020-04-15	Boston	38	active
3	1	1	ClinicFlow AI	2021-09-04	New York	22	active
4	2	2	LedgerLens	2021-06-10	London	26	active
5	3	3	LearnLoop AI	2022-02-05	Toronto	19	active
6	4	4	RoboWeave	2021-03-20	Munich	54	active
7	5	5	ShieldMind	2022-09-01	Singapore	31	active
8	6	6	AgriSense	2020-11-12	Amsterdam	14	active
9	7	7	ClimaForge	2023-01-18	Copenhagen	8	active
10	8	8	LexiPilot	2021-08-22	Dublin	12	active
11	15	9	SupplyPilot	2022-05-17	Tokyo	23	inactive
12	9	9	FactoryMind	2019-05-11	Stuttgart	1250	active
13	10	10	TransitIQ	2022-07-04	Stockholm	0	active
14	11	11	DataHarbor	2020-02-09	Zurich	44	active
15	12	12	VoiceCraft	2019-12-02	Seoul	67	active
16	13	13	UrbanTwin	2024-01-09	Helsinki	5	active
\.


--
-- Name: founder_founder_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.founder_founder_id_seq', 15, true);


--
-- Name: funding_round_funding_round_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.funding_round_funding_round_id_seq', 23, true);


--
-- Name: industry_industry_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.industry_industry_id_seq', 14, true);


--
-- Name: investment_investment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.investment_investment_id_seq', 46, true);


--
-- Name: investor_investor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.investor_investor_id_seq', 10, true);


--
-- Name: startup_startup_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.startup_startup_id_seq', 16, true);


--
-- Name: funding_round ex_funding_round_no_overlap; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funding_round
    ADD CONSTRAINT ex_funding_round_no_overlap EXCLUDE USING gist (startup_id WITH =, fundraising_period WITH &&);


--
-- Name: founder pk_founder; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.founder
    ADD CONSTRAINT pk_founder PRIMARY KEY (founder_id);


--
-- Name: funding_round pk_funding_round; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funding_round
    ADD CONSTRAINT pk_funding_round PRIMARY KEY (funding_round_id);


--
-- Name: industry pk_industry; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.industry
    ADD CONSTRAINT pk_industry PRIMARY KEY (industry_id);


--
-- Name: investment pk_investment; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.investment
    ADD CONSTRAINT pk_investment PRIMARY KEY (investment_id);


--
-- Name: investor pk_investor; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.investor
    ADD CONSTRAINT pk_investor PRIMARY KEY (investor_id);


--
-- Name: startup pk_startup; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.startup
    ADD CONSTRAINT pk_startup PRIMARY KEY (startup_id);


--
-- Name: founder uq_founder_email; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.founder
    ADD CONSTRAINT uq_founder_email UNIQUE (email);


--
-- Name: industry uq_industry_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.industry
    ADD CONSTRAINT uq_industry_name UNIQUE (name);


--
-- Name: investment uq_investment_investor_funding_round; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.investment
    ADD CONSTRAINT uq_investment_investor_funding_round UNIQUE (investor_id, funding_round_id);


--
-- Name: ix_investment_funding_round_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_investment_funding_round_id ON public.investment USING btree (funding_round_id);


--
-- Name: ix_startup_founder_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_startup_founder_id ON public.startup USING btree (founder_id);


--
-- Name: ix_startup_industry_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_startup_industry_id ON public.startup USING btree (industry_id);


--
-- Name: funding_round fk_funding_round_startup; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funding_round
    ADD CONSTRAINT fk_funding_round_startup FOREIGN KEY (startup_id) REFERENCES public.startup(startup_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: investment fk_investment_funding_round; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.investment
    ADD CONSTRAINT fk_investment_funding_round FOREIGN KEY (funding_round_id) REFERENCES public.funding_round(funding_round_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: investment fk_investment_investor; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.investment
    ADD CONSTRAINT fk_investment_investor FOREIGN KEY (investor_id) REFERENCES public.investor(investor_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: startup fk_startup_founder; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.startup
    ADD CONSTRAINT fk_startup_founder FOREIGN KEY (founder_id) REFERENCES public.founder(founder_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: startup fk_startup_industry; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.startup
    ADD CONSTRAINT fk_startup_industry FOREIGN KEY (industry_id) REFERENCES public.industry(industry_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict suKcSR3z2hEII2xrY2aDyodsgpabR4Z1UFN6UxR1Be9aCbQmm2qwS0yAIbjFtNh

