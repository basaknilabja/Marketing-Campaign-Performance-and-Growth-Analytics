# SQL Scripts — Marketing Campaign Performance & Growth Analytics

These curated scripts are the portfolio-ready SQL deliverables selected from the original exploratory SQL files.

## Requirements
- MySQL 8.0+ (CTEs are used in the analysis script).
- Create/import the four source tables before running data-quality and analysis scripts.

## Recommended execution order
1. `01_create_schema.sql` — creates the database and four related tables.
2. Import the CSV files into the matching tables using MySQL Workbench's Table Data Import Wizard.
   - Import `campaigns.csv` first.
   - Then `daily_spend.csv`, `leads.csv`, and `conversions.csv`.
3. `02_data_quality_checks.sql` — checks row counts, duplicate keys, relationships, dates and numeric/business rules.
4. `03_business_analysis.sql` — produces portfolio KPIs, channel performance, campaign performance, ROAS segments and conversion analysis.

## Why these scripts were selected
- Repeated exploratory commands and duplicate queries were removed.
- Hard-coded KPI calculations were replaced with calculations from the database.
- Aggregations are performed separately at the appropriate grain before joining, helping prevent spend/revenue duplication.
- `LEFT JOIN` is used in the campaign master query so campaigns without activity are not silently excluded.
- ROAS segments are explicitly labelled as ROAS segments, not profitability segments.

## Important interpretation notes
- ROAS = attributed revenue / advertising spend. It is not profit.
- CPL = advertising spend / leads.
- Trial and purchase are distinct conversion types in this dataset; they should not be presented as sequential funnel stages.
- Zero revenue on trials is expected in this dataset and is not automatically a data-quality error.
- The `spend_vs_original_budget_pct` calculation compares total observed spend with the source campaign budget. It is not the separate synthetic monthly budget plan used in later project work.
- Synthetic cost and operating-cost analysis was performed in the Python workflow and is not included in these four source-table SQL queries.

## Source data
Analytics Engineering. (2026). *Marketing Campaigns & Conversions Dataset* (Version 1.0.1).
https://www.analyticsengineering.com/datasets/marketing-campaigns

The source dataset is synthetic educational data and is licensed under **CC BY 4.0**. Retain attribution when redistributing the source CSV files. The SQL scripts in this folder are the curated project queries.

## Original files
The original exploratory files were `query1.sql` and `Query2.sql`. These curated scripts consolidate the useful schema, validation and analysis queries into a reproducible sequence.
