-- Marketing Campaign Performance & Growth Analytics
-- File: 01_create_schema.sql
-- Database: MySQL 8.0+
-- Purpose: Create normalized source tables for the project.
-- Import CSV files after running this script, in this order:
-- 1. campaigns.csv
-- 2. daily_spend.csv
-- 3. leads.csv
-- 4. conversions.csv

CREATE DATABASE IF NOT EXISTS marketing_campaign_db;
USE marketing_campaign_db;

CREATE TABLE IF NOT EXISTS campaigns (
    campaign_id   VARCHAR(50)  PRIMARY KEY,
    campaign_name VARCHAR(255) NOT NULL,
    channel       VARCHAR(50)  NOT NULL,
    objective     VARCHAR(50)  NOT NULL,
    start_date    DATE         NOT NULL,
    end_date      DATE         NOT NULL,
    budget        DECIMAL(12,2) NOT NULL,
    CONSTRAINT chk_campaign_dates CHECK (start_date <= end_date),
    CONSTRAINT chk_campaign_budget CHECK (budget >= 0)
);

CREATE TABLE IF NOT EXISTS daily_spend (
    spend_id     VARCHAR(50) PRIMARY KEY,
    campaign_id  VARCHAR(50) NOT NULL,
    spend_date   DATE NOT NULL,
    impressions  INT NOT NULL,
    clicks       INT NOT NULL,
    spend        DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_daily_spend_campaign
        FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id),
    CONSTRAINT chk_daily_impressions CHECK (impressions >= 0),
    CONSTRAINT chk_daily_clicks CHECK (clicks >= 0),
    CONSTRAINT chk_daily_spend CHECK (spend >= 0)
);

CREATE TABLE IF NOT EXISTS leads (
    lead_id      VARCHAR(50) PRIMARY KEY,
    campaign_id  VARCHAR(50) NOT NULL,
    created_at   DATE NOT NULL,
    lead_source  VARCHAR(50) NOT NULL,
    lead_score   INT NOT NULL,
    CONSTRAINT fk_leads_campaign
        FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id),
    CONSTRAINT chk_lead_score CHECK (lead_score BETWEEN 1 AND 100)
);

CREATE TABLE IF NOT EXISTS conversions (
    conversion_id   VARCHAR(50) PRIMARY KEY,
    lead_id         VARCHAR(50) NOT NULL,
    converted_at    DATE NOT NULL,
    conversion_type VARCHAR(50) NOT NULL,
    revenue         DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_conversions_lead
        FOREIGN KEY (lead_id) REFERENCES leads(lead_id),
    CONSTRAINT uq_conversions_lead UNIQUE (lead_id),
    CONSTRAINT chk_conversion_revenue CHECK (revenue >= 0)
);

-- Confirm database and table creation.
SELECT DATABASE() AS active_database;
SHOW TABLES;
