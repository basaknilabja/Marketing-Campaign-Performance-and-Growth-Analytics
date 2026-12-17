-- Marketing Campaign Performance & Growth Analytics
-- File: 03_business_analysis.sql
-- Database: MySQL 8.0+
-- MySQL 8.0+ required for Common Table Expressions (CTEs).

USE marketing_campaign_db;

-- 1. Portfolio baseline KPIs.
-- Each source table is aggregated independently to avoid join fan-out.
SELECT
    (SELECT COUNT(*) FROM campaigns) AS total_campaigns,
    (SELECT ROUND(SUM(spend), 2) FROM daily_spend) AS advertising_spend,
    (SELECT SUM(impressions) FROM daily_spend) AS impressions,
    (SELECT SUM(clicks) FROM daily_spend) AS clicks,
    (SELECT COUNT(*) FROM leads) AS leads,
    (SELECT COUNT(*) FROM conversions) AS conversions,
    (SELECT COUNT(*) FROM conversions WHERE conversion_type = 'trial') AS trials,
    (SELECT COUNT(*) FROM conversions WHERE conversion_type = 'purchase') AS purchases,
    (SELECT ROUND(SUM(revenue), 2) FROM conversions) AS attributed_revenue,
    ROUND(
        (SELECT SUM(clicks) FROM daily_spend) * 100.0 /
        NULLIF((SELECT SUM(impressions) FROM daily_spend), 0), 2
    ) AS ctr_pct,
    ROUND(
        (SELECT SUM(spend) FROM daily_spend) /
        NULLIF((SELECT SUM(clicks) FROM daily_spend), 0), 2
    ) AS cpc,
    ROUND(
        (SELECT SUM(spend) FROM daily_spend) /
        NULLIF((SELECT COUNT(*) FROM leads), 0), 2
    ) AS cpl,
    ROUND(
        (SELECT SUM(revenue) FROM conversions) /
        NULLIF((SELECT SUM(spend) FROM daily_spend), 0), 2
    ) AS roas;

-- 2. Channel performance.
WITH
spend_by_channel AS (
    SELECT c.channel,
           SUM(ds.spend) AS spend,
           SUM(ds.impressions) AS impressions,
           SUM(ds.clicks) AS clicks
    FROM campaigns c
    JOIN daily_spend ds ON ds.campaign_id = c.campaign_id
    GROUP BY c.channel
),
leads_by_channel AS (
    SELECT c.channel, COUNT(*) AS leads
    FROM campaigns c
    JOIN leads l ON l.campaign_id = c.campaign_id
    GROUP BY c.channel
),
conversions_by_channel AS (
    SELECT c.channel,
           COUNT(cv.conversion_id) AS conversions,
           SUM(cv.conversion_type = 'trial') AS trials,
           SUM(cv.conversion_type = 'purchase') AS purchases,
           SUM(cv.revenue) AS revenue
    FROM campaigns c
    JOIN leads l ON l.campaign_id = c.campaign_id
    JOIN conversions cv ON cv.lead_id = l.lead_id
    GROUP BY c.channel
)
SELECT
    s.channel,
    ROUND(s.spend, 2) AS advertising_spend,
    s.impressions,
    s.clicks,
    l.leads,
    cv.conversions,
    cv.trials,
    cv.purchases,
    ROUND(cv.revenue, 2) AS attributed_revenue,
    ROUND(s.clicks * 100.0 / NULLIF(s.impressions, 0), 2) AS ctr_pct,
    ROUND(s.spend / NULLIF(s.clicks, 0), 2) AS cpc,
    ROUND(s.spend / NULLIF(l.leads, 0), 2) AS cpl,
    ROUND(cv.revenue / NULLIF(s.spend, 0), 2) AS roas
FROM spend_by_channel s
JOIN leads_by_channel l ON l.channel = s.channel
JOIN conversions_by_channel cv ON cv.channel = s.channel
ORDER BY roas DESC;

-- 3. Campaign-level performance master query.
WITH
spend_by_campaign AS (
    SELECT campaign_id,
           SUM(spend) AS spend,
           SUM(impressions) AS impressions,
           SUM(clicks) AS clicks
    FROM daily_spend
    GROUP BY campaign_id
),
leads_by_campaign AS (
    SELECT campaign_id, COUNT(*) AS leads
    FROM leads
    GROUP BY campaign_id
),
conversions_by_campaign AS (
    SELECT l.campaign_id,
           COUNT(cv.conversion_id) AS conversions,
           SUM(cv.conversion_type = 'trial') AS trials,
           SUM(cv.conversion_type = 'purchase') AS purchases,
           SUM(cv.revenue) AS revenue
    FROM leads l
    JOIN conversions cv ON cv.lead_id = l.lead_id
    GROUP BY l.campaign_id
)
SELECT
    c.campaign_id,
    c.campaign_name,
    c.channel,
    c.objective,
    c.budget AS original_campaign_budget,
    COALESCE(s.spend, 0) AS advertising_spend,
    COALESCE(s.impressions, 0) AS impressions,
    COALESCE(s.clicks, 0) AS clicks,
    COALESCE(l.leads, 0) AS leads,
    COALESCE(cv.conversions, 0) AS conversions,
    COALESCE(cv.trials, 0) AS trials,
    COALESCE(cv.purchases, 0) AS purchases,
    COALESCE(cv.revenue, 0) AS attributed_revenue,
    ROUND(s.clicks * 100.0 / NULLIF(s.impressions, 0), 2) AS ctr_pct,
    ROUND(s.spend / NULLIF(s.clicks, 0), 2) AS cpc,
    ROUND(s.spend / NULLIF(l.leads, 0), 2) AS cpl,
    ROUND(cv.conversions * 100.0 / NULLIF(l.leads, 0), 2) AS lead_to_conversion_pct,
    ROUND(cv.purchases * 100.0 / NULLIF(l.leads, 0), 2) AS lead_to_purchase_pct,
    ROUND(cv.revenue / NULLIF(s.spend, 0), 2) AS roas,
    ROUND(s.spend * 100.0 / NULLIF(c.budget, 0), 2) AS spend_vs_original_budget_pct
FROM campaigns c
LEFT JOIN spend_by_campaign s ON s.campaign_id = c.campaign_id
LEFT JOIN leads_by_campaign l ON l.campaign_id = c.campaign_id
LEFT JOIN conversions_by_campaign cv ON cv.campaign_id = c.campaign_id
ORDER BY roas DESC;

-- 4. Campaign counts and financial contribution by ROAS segment.
-- This is a ROAS classification, not a profitability classification.
WITH campaign_metrics AS (
    SELECT
        c.campaign_id,
        COALESCE(s.spend, 0) AS spend,
        COALESCE(r.revenue, 0) AS revenue,
        COALESCE(r.revenue, 0) / NULLIF(s.spend, 0) AS roas
    FROM campaigns c
    LEFT JOIN (
        SELECT campaign_id, SUM(spend) AS spend
        FROM daily_spend GROUP BY campaign_id
    ) s ON s.campaign_id = c.campaign_id
    LEFT JOIN (
        SELECT l.campaign_id, SUM(cv.revenue) AS revenue
        FROM leads l
        JOIN conversions cv ON cv.lead_id = l.lead_id
        GROUP BY l.campaign_id
    ) r ON r.campaign_id = c.campaign_id
),
classified AS (
    SELECT *,
        CASE
            WHEN roas IS NULL THEN 'No ROAS'
            WHEN roas >= 6 THEN 'High ROAS'
            WHEN roas >= 4 THEN 'Medium ROAS'
            ELSE 'Low ROAS'
        END AS roas_category
    FROM campaign_metrics
)
SELECT
    roas_category,
    COUNT(*) AS campaign_count,
    ROUND(AVG(roas), 2) AS average_campaign_roas,
    ROUND(SUM(spend), 2) AS advertising_spend,
    ROUND(SUM(revenue), 2) AS attributed_revenue,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS aggregate_roas
FROM classified
GROUP BY roas_category
ORDER BY CASE roas_category
    WHEN 'High ROAS' THEN 1
    WHEN 'Medium ROAS' THEN 2
    WHEN 'Low ROAS' THEN 3
    ELSE 4
END;

-- 5. Zero-revenue and positive-revenue conversions.
SELECT
    conversion_type,
    COUNT(*) AS conversion_count,
    SUM(revenue = 0) AS zero_revenue_count,
    SUM(revenue > 0) AS positive_revenue_count,
    ROUND(SUM(revenue), 2) AS attributed_revenue
FROM conversions
GROUP BY conversion_type
ORDER BY conversion_type;

-- 6. Average revenue per purchase by campaign.
-- This is average purchase value, not total campaign revenue or profit.
SELECT
    l.campaign_id,
    COUNT(cv.conversion_id) AS purchase_count,
    ROUND(SUM(cv.revenue), 2) AS purchase_revenue,
    ROUND(AVG(cv.revenue), 2) AS average_revenue_per_purchase
FROM leads l
JOIN conversions cv ON cv.lead_id = l.lead_id
WHERE cv.conversion_type = 'purchase'
GROUP BY l.campaign_id
ORDER BY average_revenue_per_purchase DESC;
