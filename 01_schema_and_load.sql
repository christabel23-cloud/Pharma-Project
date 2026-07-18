-- ============================================================
-- Schema for Global Healthcare & Pharma 2010-2026 dataset
-- Run this first, in a database you've already created, e.g.:
--   CREATE DATABASE pharma_analysis;
--   USE pharma_analysis;
-- ============================================================

DROP TABLE IF EXISTS clinical_trials;
CREATE TABLE clinical_trials (
    trial_id                    VARCHAR(20)  PRIMARY KEY,
    completion_date              DATE,
    year                         INT,
    sponsor                      VARCHAR(100),
    therapy_area                 VARCHAR(50),
    phase                        VARCHAR(20),
    enrollment_n                 INT,
    duration_months              INT,
    outcome                      VARCHAR(100),
    is_success                   TINYINT,
    is_failure                   TINYINT,
    estimated_stock_impact_pct   DECIMAL(6,2)
);

DROP TABLE IF EXISTS biotech_funding;
CREATE TABLE biotech_funding (
    deal_id                 VARCHAR(20) PRIMARY KEY,
    date                    DATE,
    year                    INT,
    deal_type               VARCHAR(30),
    acquirer_or_investors   VARCHAR(150),
    target_or_company       VARCHAR(150),
    value_usd_bn            DECIMAL(10,3),
    description             VARCHAR(255),
    is_megadeal              TINYINT,
    is_real_headline          TINYINT
);

-- ============================================================
-- Load the data. Easiest path in DBeaver: right-click each table
-- in the Database Navigator -> Import Data -> point it at the
-- matching CSV in /data. DBeaver will map the columns for you.
--
-- If you'd rather use LOAD DATA (faster, but MySQL restricts which
-- local files it can read), this is the raw SQL equivalent:
-- ============================================================

-- LOAD DATA LOCAL INFILE '/absolute/path/to/data/clinical_trials.csv'
-- INTO TABLE clinical_trials
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- LOAD DATA LOCAL INFILE '/absolute/path/to/data/biotech_funding.csv'
-- INTO TABLE biotech_funding
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;
