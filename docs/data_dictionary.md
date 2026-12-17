# Data Dictionary — Marketing Campaign Performance & Growth Analytics

## 1. Project data overview

The project combines four source datasets with four synthetic supporting datasets. The four source CSV files are from the Marketing Campaigns & Conversions Dataset published by Analytics Engineering. The supporting cost and budget files are synthetic project inputs used for estimated profitability and budget analysis.

> **Important:** The original source dataset is synthetic educational data. Cost, operating-cost and budget assumptions are also synthetic. Profit and margin figures in this project are estimates under those assumptions, not audited company financial results.

## 2. Original source datasets

### `campaigns.csv` — campaign master/reference data

| Column | Meaning |
|---|---|
| `campaign_id` | Unique campaign identifier; primary key |
| `campaign_name` | Campaign name |
| `channel` | Marketing channel |
| `objective` | Campaign objective |
| `start_date` | Campaign start date |
| `end_date` | Campaign end date |
| `budget` | Source-provided campaign budget |

Expected grain: one row per campaign (120 rows).

### `daily_spend.csv` — daily advertising performance

| Column | Meaning |
|---|---|
| `spend_id` | Unique daily-spend record identifier; primary key |
| `campaign_id` | Campaign reference; foreign key to `campaigns.csv` |
| `spend_date` | Date of the advertising activity |
| `impressions` | Number of ad impressions |
| `clicks` | Number of ad clicks |
| `spend` | Advertising spend for the record |

Expected grain: one campaign per spend date/record (11,240 rows).

### `leads.csv` — lead-level data

| Column | Meaning |
|---|---|
| `lead_id` | Unique lead identifier; primary key |
| `campaign_id` | Campaign that generated the lead; foreign key to `campaigns.csv` |
| `created_at` | Lead creation date |
| `lead_source` | Source/channel recorded for the lead |
| `lead_score` | Lead score supplied in the dataset |

Expected grain: one row per lead (261,684 rows).

### `conversions.csv` — conversion and revenue data

| Column | Meaning |
|---|---|
| `conversion_id` | Unique conversion identifier; primary key |
| `lead_id` | Lead associated with the conversion; unique foreign key to `leads.csv` in the SQL model |
| `converted_at` | Conversion date |
| `conversion_type` | Conversion type, such as trial or purchase |
| `revenue` | Revenue attributed to the conversion record |

Expected grain: one row per conversion (39,696 rows).

**Relationship note:** `conversions.csv` does not contain `campaign_id`. Campaign attribution is obtained by joining `conversions.lead_id` to `leads.lead_id`, then using `leads.campaign_id`.

## 3. Synthetic supporting datasets

The project working files are retained with their original filenames:

| File | Intended role in the project |
|---|---|
| `conversion_costs.csv` | Synthetic conversion-level cost components used in variable-cost calculations |
| `campaign_operating_costs.csv` | Synthetic campaign operating-cost inputs |
| `campaign_budget_plan.csv` | Synthetic monthly planned/revised budget information (confirm the actual extension in Windows) |
| `campaign_cost_assumptions.csv` | Synthetic campaign-level cost assumptions |

These are supporting model inputs, not original source datasets. Their exact column-level definitions should be added after checking the headers in the actual files. Do not infer or rename fields without checking the files.

## 4. Derived analytical dataset

### `campaign_master.csv`

A Python-generated campaign-level analytical dataset. It consolidates campaign details and aggregated spend, engagement, lead, conversion, revenue, cost, profitability, budget and management-classification fields.

The notebook previously reported a shape of 120 rows × 50 columns. Use the current exported CSV header as the definitive field list; column names can evolve as the notebook is refined.

Expected grain: one row per campaign.

## 5. KPI definitions

| KPI | Definition |
|---|---|
| CTR | Clicks ÷ impressions × 100 |
| CPC | Advertising spend ÷ clicks |
| CPL | Advertising spend ÷ leads |
| Lead-to-conversion rate | Conversions ÷ leads × 100 |
| Lead-to-purchase rate | Purchases ÷ leads × 100 |
| ROAS | Attributed revenue ÷ advertising spend |
| Estimated campaign profit | Attributed revenue − advertising spend − estimated variable costs − estimated operating costs |
| Estimated profit margin | Estimated campaign profit ÷ attributed revenue × 100 |
| Budget utilization | Actual advertising spend ÷ applicable planned budget × 100 |

**Interpretation cautions**
- ROAS is a revenue-to-advertising-spend ratio; it is not profit.
- Attributed revenue is not necessarily incremental revenue.
- Trial and purchase are distinct conversion types in this dataset. Do not describe them as sequential funnel stages without separate evidence.
- Zero-revenue trial records are expected in the supplied data and should not automatically be treated as missing revenue.
- Keep source campaign budget, synthetic monthly planned budget, revised budget and actual advertising spend clearly distinguished.
