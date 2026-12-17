-- Marketing Campaign Performance & Growth Analytics
-- File: 02_data_quality_checks.sql
-- Database: MySQL 8.0+
-- Run after importing all four CSV source tables.

USE marketing_campaign_db;

-- 1. Source-table record counts.
SELECT 'campaigns' AS table_name, COUNT(*) AS row_count FROM campaigns
UNION ALL
SELECT 'daily_spend', COUNT(*) FROM daily_spend
UNION ALL
SELECT 'leads', COUNT(*) FROM leads
UNION ALL
SELECT 'conversions', COUNT(*) FROM conversions;

-- 2. Duplicate primary-key checks (expected: zero rows from each query).
SELECT campaign_id, COUNT(*) AS duplicate_count
FROM campaigns GROUP BY campaign_id HAVING COUNT(*) > 1;

SELECT spend_id, COUNT(*) AS duplicate_count
FROM daily_spend GROUP BY spend_id HAVING COUNT(*) > 1;

SELECT lead_id, COUNT(*) AS duplicate_count
FROM leads GROUP BY lead_id HAVING COUNT(*) > 1;

SELECT conversion_id, COUNT(*) AS duplicate_count
FROM conversions GROUP BY conversion_id HAVING COUNT(*) > 1;

-- 3. Referential-integrity checks (expected invalid rows: zero).
SELECT COUNT(*) AS orphan_daily_spend_rows
FROM daily_spend ds
LEFT JOIN campaigns c ON ds.campaign_id = c.campaign_id
WHERE c.campaign_id IS NULL;

SELECT COUNT(*) AS orphan_lead_rows
FROM leads l
LEFT JOIN campaigns c ON l.campaign_id = c.campaign_id
WHERE c.campaign_id IS NULL;

SELECT COUNT(*) AS orphan_conversion_rows
FROM conversions cv
LEFT JOIN leads l ON cv.lead_id = l.lead_id
WHERE l.lead_id IS NULL;

-- 4. Date validation.
SELECT COUNT(*) AS invalid_campaign_date_ranges
FROM campaigns
WHERE start_date > end_date;

SELECT COUNT(*) AS spend_dates_outside_campaign
FROM daily_spend ds
JOIN campaigns c ON ds.campaign_id = c.campaign_id
WHERE ds.spend_date < c.start_date OR ds.spend_date > c.end_date;

SELECT COUNT(*) AS lead_dates_outside_campaign
FROM leads l
JOIN campaigns c ON l.campaign_id = c.campaign_id
WHERE l.created_at < c.start_date OR l.created_at > c.end_date;

SELECT COUNT(*) AS conversions_before_lead_date
FROM conversions cv
JOIN leads l ON cv.lead_id = l.lead_id
WHERE cv.converted_at < l.created_at;

-- 5. Numeric and business-rule checks.
SELECT
    SUM(budget IS NULL) AS missing_budgets,
    SUM(budget < 0) AS negative_budgets,
    MIN(budget) AS minimum_budget,
    MAX(budget) AS maximum_budget
FROM campaigns;

SELECT
    SUM(impressions < 0) AS negative_impressions,
    SUM(clicks < 0) AS negative_clicks,
    SUM(spend < 0) AS negative_spend,
    SUM(clicks > impressions) AS clicks_exceeding_impressions
FROM daily_spend;

SELECT
    SUM(lead_score IS NULL) AS missing_lead_scores,
    SUM(lead_score < 1 OR lead_score > 100) AS invalid_lead_scores,
    MIN(lead_score) AS minimum_lead_score,
    MAX(lead_score) AS maximum_lead_score
FROM leads;

SELECT
    SUM(revenue IS NULL) AS missing_revenue,
    SUM(revenue < 0) AS negative_revenue,
    SUM(revenue = 0) AS zero_revenue,
    SUM(revenue > 0) AS positive_revenue
FROM conversions;

-- 6. Understand zero-revenue conversions by conversion type.
-- Zero revenue is expected for trials in this dataset; do not treat it
-- automatically as missing or erroneous data.
SELECT
    conversion_type,
    COUNT(*) AS conversion_count,
    SUM(revenue = 0) AS zero_revenue_count,
    SUM(revenue > 0) AS positive_revenue_count,
    ROUND(SUM(revenue), 2) AS attributed_revenue
FROM conversions
GROUP BY conversion_type
ORDER BY conversion_type;
