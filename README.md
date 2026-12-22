# IKEA Customer Analytics \| RFM Segmentation & Churn Analysis

An end-to-end retail analytics portfolio project using SQL, Python and
Power BI to explore customer behaviour, revenue performance and
retention opportunities.

## Project Overview

I developed an interactive business intelligence report to transform transactional retail data into actionable customer insights. It combines data preparation, customer
segmentation using Recency, Frequency and Monetary (RFM) analysis, and
dashboard development to support data-driven customer retention
strategies.

## Business Objectives

- Identify high-value customers and their contribution to revenue.
- Analyse customer churn and identify at-risk segments.
- Evaluate revenue and customer trends across months, quarters and
  years.
- Compare customer performance across segments and countries.
- Develop actionable customer retention recommendations.

## Tools & Technologies

| Technology        | Application                                  |
|-------------------|----------------------------------------------|
| SQL Server / SSMS | Data cleaning, validation and transformation |
| Python / pandas   | RFM scoring, segmentation and churn analysis |
| Jupyter Notebook  | Analytical workflow                          |
| Microsoft Excel   | Analysis-ready data exchange                 |
| Power BI Desktop  | Interactive dashboards and reporting         |
| DAX               | Business metrics and KPI calculations        |

## Dataset

The project uses the [Online Retail II
dataset](https://archive.ics.uci.edu/dataset/502/online+retail+ii) from
the UCI Machine Learning Repository. It contains 1,067,371 raw
transaction records from a UK-based online retailer between December
2009 and December 2011. The dataset is licensed under CC BY 4.0.

## Analytical Workflow

1.  **Data preparation:** Combine transaction sheets, standardise data
    types and dates, check missing customer identifiers and remove
    duplicate records.
2.  **RFM analysis:** Calculate recency, frequency and monetary value
    for each customer and assign scores from 1 to 5.
3.  **Customer segmentation:** Classify customers into six behavioural
    segments.
4.  **Churn analysis:** Use a 90-day inactivity threshold as a churn
    proxy.
5.  **Dashboard development:** Combine customer-level results with
    transactional data and create interactive Power BI reports.

## Key Performance Indicators

| Metric                 | Dashboard result |
|------------------------|-----------------:|
| Total customers        |            5,881 |
| Total revenue          |           £17.4M |
| Customer churn rate    |           50.86% |
| Average customer value |           £2,954 |

## Customer Segmentation

| Segment         | Customers | Suggested strategy                        |
|-----------------|----------:|-------------------------------------------|
| Champions       |     1,291 | VIP rewards and exclusive offers          |
| Loyal           |     1,416 | Loyalty programmes and cross-selling      |
| At Risk         |       821 | Personalised re-engagement campaigns      |
| New             |       442 | Onboarding and second-purchase incentives |
| Needs Attention |       387 | Targeted offers and engagement reminders  |
| Lost            |     1,524 | Selective win-back campaigns              |

## Power BI Dashboard

### 1. Home

- Interactive navigation to report pages.
- Glossary of key customer analytics metrics.

### 2. Business Overview

- Customer, revenue, churn and average customer value KPIs.
- Revenue and customer views using bookmark navigation.
- Segment-level revenue and retention analysis.
- Monthly, quarterly and yearly performance trends.

### 3. RFM Analysis

- Segment and country performance summaries.
- Average recency, frequency and monetary scores.
- Average customer value by segment and country.
- Churn trends across months, quarters and years.

### Interactive Features

- Month, quarter, year, country, segment and churn-status slicers.
- Bookmark-based visual switching.
- Page navigation and clear-all-slicers controls.
- Dynamic DAX measures.

## Key Business Insights

- Champions account for approximately 22% of customers and 68% of
  revenue, indicating substantial revenue concentration.
- The reported churn rate of 50.86% highlights an opportunity to improve
  customer retention.
- Champions have an average customer value of approximately £9,169,
  compared with £429 for Lost customers.
- Q4 records the highest aggregated quarterly revenue, at approximately
  £6.2M, suggesting seasonal demand concentration.

These results are based on the displayed dashboard and have not been independently audited.
Churn is an inactivity-based indicator rather than confirmed permanent
customer loss.

## Business Recommendations

- Prioritise retention of high-value customers through personalised
  loyalty initiatives.
- Develop targeted reactivation campaigns for At Risk customers.
- Encourage repeat purchases among newly acquired customers.
- Plan seasonal promotions and inventory around Q4 demand, subject to
  further validation.
- Monitor customer segment migration and retention performance
  regularly.

## Skills Demonstrated

SQL · Python · pandas · Data Cleaning · Exploratory Data Analysis · RFM
Analysis · Customer Segmentation · Churn Analysis · Power BI · DAX ·
Data Visualisation · Business Intelligence · Data Storytelling

## Reproducing the Analysis

1.  Download the Online Retail II dataset from UCI.
2.  Prepare and validate the transaction data using SQL.
3.  Run the RFM segmentation notebook in Jupyter.
4.  Export the analysis-ready dataset.
5.  Open the Power BI report and update its data source path before
    refreshing.

## Data Source & Acknowledgment

- [Online Retail II — UCI Machine Learning
  Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
- Project design and methodology adapted from an existing educational reference.

## Processed Dataset Downloads

- [Cleaned Retail Data (CSV)](https://github.com/bhanuprakashreddymule/IKEA-Customer-Analytics/releases/download/v1.0.0/RetailCleaned.csv)
- [Power BI Dataset (Excel)](https://github.com/bhanuprakashreddymule/IKEA-Customer-Analytics/releases/download/v1.0.0/EcommerceDashboardData.xlsx)

## Disclaimer

This is an educational portfolio project inspired by a fictional retail
business scenario. It is not affiliated with or endorsed by IKEA. The
dashboard uses public anonymised retail data and does not represent
IKEA’s actual customers, financial results or business performance.
