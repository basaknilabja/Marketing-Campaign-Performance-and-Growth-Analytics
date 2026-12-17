# Marketing Campaign Performance & Growth Analytics

An end-to-end marketing analytics portfolio project using **MySQL,
Python, Jupyter Notebook and Power BI** to evaluate campaign
performance, understand channel effectiveness, estimate campaign
profitability using synthetic cost assumptions, and support
budget-allocation decisions.

> **Data and interpretation notice:** The source marketing dataset is
> synthetic educational data. The supporting cost and budget files are
> synthetic modelling inputs. Estimated profit and margin are
> scenario/model outputs under those assumptions---not audited financial
> results or evidence of actual company performance.

## Dashboard Preview

![Executive Overview](screenshots/02_Executive_Overview.png)

Explore all seven report pages in the [`screenshots/`](screenshots/)
folder.

## Project at a glance

  -----------------------------------------------------------------------
  Item                                Description
  ----------------------------------- -----------------------------------
  Business area                       Digital marketing and campaign
                                      performance

  Source campaigns                    120

  Daily advertising records           11,240

  Leads                               261,684

  Conversion records                  39,696

  Analytical campaign dataset         120 rows × 50 columns

  Tools                               MySQL 8.0+, Python, pandas, Jupyter
                                      Notebook, Power BI

  Main outputs                        SQL analysis, Python analysis,
                                      campaign master dataset,
                                      interactive Power BI report
  -----------------------------------------------------------------------

## Business problem

Marketing managers need more than a single return metric to evaluate
campaign effectiveness. This project brings together advertising
activity, lead and conversion records, attributed revenue, cost
assumptions and budget inputs to answer questions such as:

-   Which channels and campaigns generate stronger engagement and
    attributed revenue?
-   How do campaign spend, ROAS, CPL and conversion outcomes compare?
-   Which campaigns are estimated to be profitable or loss-making under
    the modelled cost assumptions?
-   Do high-ROAS campaigns always generate the greatest estimated
    profit?
-   How can budget utilisation and performance segments inform further
    review?

## Project objectives

1.  Build and validate a relational marketing database.
2.  Perform data quality checks and SQL-based business analysis.
3.  Prepare a campaign-level analytical dataset using Python.
4.  Explore campaign and channel performance and conduct statistical
    comparisons.
5.  Estimate campaign profitability using synthetic variable and
    operating-cost inputs.
6.  Build an interactive Power BI management dashboard.
7.  Translate findings into campaign review, optimisation and
    budget-planning considerations.

## Dataset and attribution

The four source CSV files are:

-   `campaigns.csv`
-   `daily_spend.csv`
-   `leads.csv`
-   `conversions.csv`

The supporting synthetic files used for cost and budget modelling are:

-   `conversion_costs.csv`
-   `campaign_operating_costs.csv`
-   `campaign_budget_plan.csv`
-   `campaign_cost_assumptions.csv`

**Source attribution:** Analytics Engineering, *Marketing Campaigns &
Conversions Dataset*, Version 1.0.1 (2026).\
Dataset page:
<https://www.analyticsengineering.com/datasets/marketing-campaigns>\
Licence: Creative Commons Attribution 4.0 International (CC BY 4.0),
subject to the source page's terms. The source data is synthetic
educational data. The original source files are retained as supplied;
project transformations and analysis are separate.

## Repository structure

``` text
Marketing-Campaign-Performance-and-Growth-Analytics/
│
├── README.md
├── .gitignore
├── data/
│   ├── raw/                 # Original source CSVs, unchanged
│   ├── synthetic/           # Synthetic cost and budget inputs
│   └── processed/           # Python-generated analytical outputs
├── sql/                     # Curated schema, validation and analysis scripts
├── python/                  # Jupyter notebook
├── powerbi/                 # Power BI report (.pbix)
├── screenshots/             # Report-page screenshots
└── docs/                    # Data dictionary and methodology
```

## Tools and workflow

### 1. MySQL

The SQL scripts are organised in execution order:

1.  `sql/01_create_schema.sql` --- creates the database and source
    tables.
2.  Import the four source CSV files into their corresponding tables.
3.  `sql/02_data_quality_checks.sql` --- checks row counts, duplicate
    keys, referential integrity, date validity and numeric/business
    rules.
4.  `sql/03_business_analysis.sql` --- calculates portfolio KPIs and
    channel-, campaign- and ROAS-segment performance.

### 2. Python

The notebook `python/Marketing_Campaign.ipynb` covers data loading,
validation, joins, aggregation, exploratory analysis, statistical
testing, synthetic cost modelling, profitability analysis and creation
of the campaign-level analytical dataset.

The exported `data/processed/campaign_master.csv` contains 120 campaign
records and 50 columns in the validated project output. Additional
processed outputs support campaign prioritisation, budget review,
scenario allocation, sensitivity analysis and management
recommendations.

### 3. Power BI

The report contains seven pages:

1.  Navigation
2.  Executive Overview
3.  Channel Performance
4.  Campaign Performance
5.  Campaign Detail
6.  Funnel & Conversion
7.  Profitability & Budget

The report includes KPI cards, channel comparisons, campaign rankings,
slicers, drill-through and profitability/budget views.

## Selected portfolio results

The validated project baseline is:

  KPI                                    Result
  --------------------------- -----------------
  Advertising spend               ₹45,23,050.02
  Attributed revenue            ₹2,15,61,839.01
  ROAS                                    4.77x
  Estimated campaign profit       ₹15,15,330.65
  Estimated profit margin                 7.03%
  Budget utilisation                     83.47%

### ROAS segment analysis

  -----------------------------------------------------------------------
  ROAS             Campaigns        Average    Advertising     Attributed
  segment                     campaign ROAS          spend        revenue
  ----------- -------------- -------------- -------------- --------------
  High ROAS               38          8.54x    ₹10.61 lakh    ₹85.22 lakh
  (≥ 6x)                                                   

  Medium ROAS             32          4.78x    ₹14.57 lakh    ₹69.40 lakh
  (≥ 4x and                                                
  \< 6x)                                                   

  Low ROAS                50          2.98x    ₹20.06 lakh    ₹60.99 lakh
  (\< 4x)                                                  
  -----------------------------------------------------------------------

These are ROAS categories, not profitability categories. Campaign-level
profitability must be evaluated separately.

### Estimated profit margin by channel

  Channel         Estimated profit margin
  ------------- -------------------------
  Affiliate                        17.25%
  Paid Search                      13.18%
  Paid Social                       9.78%
  Display                          -1.48%
  Video                           -27.45%

These margins depend on the synthetic cost assumptions and should be
interpreted as modelled estimates.

## Key analytical considerations

-   **ROAS is not profit.** ROAS is attributed revenue divided by
    advertising spend. Cost structure matters when estimating
    profitability.
-   **High ROAS does not guarantee the highest estimated profit.**
    Campaigns should be compared using absolute estimated profit,
    margin, spend and cost assumptions as well as ROAS.
-   **Attributed revenue is not necessarily incremental revenue.** The
    dataset does not establish causal lift from advertising.
-   **Trials and purchases are separate conversion types.** They should
    not be presented as sequential funnel stages without additional
    evidence.
-   **Budget fields are not interchangeable.** The source campaign
    budget, synthetic monthly planned/revised budgets and observed
    advertising spend represent different concepts.
-   **Profitability is modelled.** Synthetic variable and operating
    costs are assumptions, not actual company ledger costs.

## Project files and navigation

-   [Python Analysis](python/Marketing_Campaign.ipynb)
-   [SQL Analysis](sql/)
-   [Power BI Report](powerbi/Marketing_Campaign_Analytics.pbix)
-   [Dashboard Screenshots](screenshots/)
-   [Data Dictionary](docs/data_dictionary.md)
-   [Methodology](docs/methodology.md)

## How to explore the project

1.  Start with the Power BI screenshots in `screenshots/` for a quick
    report preview.
2.  Open `powerbi/Marketing_Campaign_Analytics.pbix` to interact with
    the report.
3.  Review `python/Marketing_Campaign.ipynb` for the Python workflow and
    statistical analysis.
4.  Review the ordered SQL scripts in `sql/`.
5.  Read `docs/data_dictionary.md` and `docs/methodology.md` for field
    definitions and analytical methods.

## Author's contribution

This portfolio project demonstrates an end-to-end workflow across
relational data modelling, SQL querying, Python data preparation and
analysis, statistical testing, DAX measures, Power BI dashboard
development and business interpretation. The source dataset and
synthetic supporting inputs are attributed separately from the author's
analytical work.

## Conclusion

This project demonstrates how marketing data can be transformed into
actionable business insights through SQL, Python and Power BI.

The analysis highlights the importance of evaluating campaign
performance through multiple dimensions---including attributed revenue,
ROAS, estimated profitability, margin and budget utilisation---rather
than relying on a single KPI.
