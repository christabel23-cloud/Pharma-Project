-- ============================================================
-- Global Healthcare & Pharma 2010-2026: analysis queries
-- Run 01_schema_and_load.sql first and make sure both tables
-- are populated before running these.
-- ============================================================

-- 1. TRIAL SUCCESS RATE BY THERAPY AREA
-- Which disease areas succeed most often, and does success move the stock?
SELECT
    therapy_area,
    COUNT(*)                                          AS total_trials,
    SUM(is_success)                                   AS successes,
    ROUND(100.0 * SUM(is_success) / COUNT(*), 1)      AS success_rate_pct,
    ROUND(AVG(estimated_stock_impact_pct), 2)         AS avg_stock_impact
FROM clinical_trials
GROUP BY therapy_area
ORDER BY success_rate_pct DESC;


-- 2. TOP 10 MOST ACTIVE SPONSORS AND THEIR SUCCESS RATES
-- Who runs the most trials, and does volume correlate with quality?
SELECT
    sponsor,
    COUNT(*)                                          AS total_trials,
    SUM(is_success)                                   AS successes,
    ROUND(100.0 * SUM(is_success) / COUNT(*), 1)      AS success_rate_pct,
    ROUND(AVG(enrollment_n), 0)                       AS avg_enrollment
FROM clinical_trials
GROUP BY sponsor
ORDER BY total_trials DESC
LIMIT 10;


-- 3. BIOTECH DEAL ACTIVITY OVER TIME
-- Track deal count, total value, and megadeals year over year
SELECT
    year,
    COUNT(*)                                          AS num_deals,
    ROUND(SUM(value_usd_bn), 1)                       AS total_value_bn,
    SUM(is_megadeal)                                  AS megadeals
FROM biotech_funding
WHERE year BETWEEN 2010 AND 2025
GROUP BY year
ORDER BY year;


-- 4. DEAL VALUE BY TYPE
-- Where does the money actually go: M&A vs venture rounds vs IPOs?
SELECT
    deal_type,
    COUNT(*)                                          AS num_deals,
    ROUND(AVG(value_usd_bn), 2)                       AS avg_deal_value_bn,
    ROUND(SUM(value_usd_bn), 1)                       AS total_value_bn
FROM biotech_funding
GROUP BY deal_type
ORDER BY total_value_bn DESC;


-- 5. JOIN: TRIAL SUCCESS RATE vs FUNDING ACTIVITY, BY YEAR
-- Combines both tables to see whether strong trial years line up with
-- strong funding years (uses a subquery + JOIN on year)
SELECT
    t.year,
    COUNT(t.trial_id)                                              AS trials,
    ROUND(100.0 * SUM(t.is_success) / COUNT(t.trial_id), 1)        AS success_rate_pct,
    f.num_deals,
    f.total_value_bn
FROM clinical_trials t
JOIN (
    SELECT year, COUNT(*) AS num_deals, ROUND(SUM(value_usd_bn), 1) AS total_value_bn
    FROM biotech_funding
    GROUP BY year
) f ON t.year = f.year
GROUP BY t.year
ORDER BY t.year;
