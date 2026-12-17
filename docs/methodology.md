# Methodology — Marketing Campaign Performance & Growth Analytics

## 1. Project objective

The project evaluates marketing campaign performance across channels and campaigns, connects advertising activity to leads and conversions, estimates campaign profitability using synthetic cost assumptions, and translates the analysis into management-oriented recommendations.

## 2. Data sources

### Original source data
- `campaigns.csv`
- `daily_spend.csv`
- `leads.csv`
- `conversions.csv`

These files are from the Marketing Campaigns & Conversions Dataset published by Analytics Engineering. The source data is synthetic educational data.

### Synthetic supporting inputs
- `conversion_costs.csv`
- `campaign_operating_costs.csv`
- `campaign_budget_plan.csv`
- `campaign_cost_assumptions.csv`

These supporting files provide synthetic cost and budget assumptions for project modelling. They must not be represented as actual company accounting records.

## 3. Tools used

- MySQL — relational database creation, data validation and SQL-based analysis.
- Python — data preparation, joins, aggregation, exploratory analysis, statistical testing, cost modelling and campaign-level dataset creation.
- Jupyter Notebook — reproducible Python workflow and analytical record.
- Power BI — data modelling, DAX measures, KPI reporting, interactive dashboards and management views.

## 4. Data preparation and integration

1. Load the four source datasets into MySQL and validate table structures and row counts.
2. Define primary and foreign-key relationships:
   - `campaigns.campaign_id` to `daily_spend.campaign_id`
   - `campaigns.campaign_id` to `leads.campaign_id`
   - `leads.lead_id` to `conversions.lead_id`
3. Validate duplicate keys, referential integrity, date ranges and numeric/business rules.
4. In Python, aggregate daily spend, leads and conversions to campaign level.
5. Link conversions to campaigns through the lead table because the conversions source does not contain a campaign identifier.
6. Integrate synthetic conversion costs, operating costs, budget plans and cost assumptions at their appropriate grain.
7. Produce a campaign-level analytical dataset for downstream analysis and Power BI.

## 5. Performance metrics

Campaign and channel performance is assessed using advertising spend, impressions, clicks, CTR, CPC, leads, CPL, conversions, purchases, attributed revenue and ROAS.

Core definitions:
- CTR = clicks / impressions × 100
- CPC = advertising spend / clicks
- CPL = advertising spend / leads
- ROAS = attributed revenue / advertising spend

Rates are calculated using the denominator stated in each metric name and are interpreted in the context of the available dataset.

## 6. Profitability estimation

Estimated campaign profit is calculated as:

`Attributed Revenue - Advertising Spend - Estimated Variable Costs - Estimated Operating Costs`

Estimated profit margin is:

`Estimated Campaign Profit / Attributed Revenue × 100`

These are modelled estimates using synthetic cost inputs. They are not actual audited profit, contribution margin or verified company financial results. Any management recommendation based on them should be treated as conditional on the assumptions.

## 7. Statistical analysis

The Python workflow includes descriptive statistics, distribution and outlier review, channel comparisons, normality checks, Kruskal–Wallis testing and Dunn post-hoc comparisons with Bonferroni adjustment.

Statistical significance does not by itself establish causality or prove that a channel will perform the same way in future campaigns.

## 8. Power BI reporting

The Power BI report contains these seven pages:
1. Navigation
2. Executive Overview
3. Channel Performance
4. Campaign Performance
5. Campaign Detail
6. Funnel & Conversion
7. Profitability & Budget

The report uses a campaign-level master table, supporting activity tables, DAX measures, slicers, ranking visuals and drill-through navigation.

## 9. Important analytical limitations

- The source dataset is synthetic and does not represent a real advertiser's operating history.
- Attributed revenue should not automatically be interpreted as incremental revenue caused by advertising.
- Cost and operating-cost inputs are synthetic assumptions; estimated profit is sensitive to those assumptions.
- Budget files are synthetic planning inputs. The source campaign budget and synthetic monthly planned/revised budgets are different concepts.
- Trial and purchase records are distinct conversion types, not proven sequential stages of one customer journey.
- Historical associations and statistical differences do not guarantee future campaign performance.

## 10. Reproducibility

The repository should include the curated SQL scripts, the Jupyter notebook, source data where permitted by the dataset licence, synthetic supporting inputs, the processed campaign master export, the Power BI report and dashboard screenshots.

The notebook should be run from a project-relative folder structure rather than relying on machine-specific absolute paths. Update any local file paths before claiming that the notebook is fully reproducible on another computer.
