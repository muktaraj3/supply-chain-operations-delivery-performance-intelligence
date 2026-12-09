# Supply Chain Operations & Delivery Performance Intelligence

## Project Overview

This project analyses supply chain operations using PostgreSQL and Power BI, with a focus on delivery performance, shipping efficiency, geographic trends, product performance and profitability.

Using the DataCo Smart Supply Chain dataset, the project explores operational patterns, identifies performance gaps and translates analytical findings into actionable business recommendations.

The analysis combines SQL-based data preparation and exploration with an interactive six-page Power BI dashboard.

## Business Objectives

The project aims to:

- Evaluate delivery performance by comparing actual and scheduled shipping durations.
- Identify shipping modes and geographic regions with higher delivery delays.
- Analyse sales and profitability across products, categories and departments.
- Examine the relationship between discount levels and average profit.
- Identify loss-making products and areas requiring further investigation.
- Translate analytical findings into practical recommendations for operational improvement.

## Dataset

**Dataset:** DataCo Smart Supply Chain Dataset

**Source:** [Kaggle – DataCo Smart Supply Chain for Big Data Analysis](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis)

The dataset contains supply chain transaction and operational records covering orders, customers, products, shipping and delivery performance.

### Dataset Overview

- **Total records analysed:** 180,519 order items
- **Unique orders:** 65,752
- **Unique customers:** 20,652
- **Unique products:** 118
- **Geographic coverage:** 5 markets and 164 countries

Each row represents an order item, rather than an individual order.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data cleaning, transformation, validation and exploratory SQL analysis |
| Microsoft Power BI | Interactive dashboard development and data visualisation |
| DAX | Calculated measures and analytical metrics |
| GitHub | Project documentation and portfolio presentation |

## Data Preparation & Cleaning

Data preparation was performed in PostgreSQL using separate raw and clean schemas.

Key steps included:

- Imported the source dataset into a raw staging table.
- Created a clean table with appropriately typed columns.
- Converted date, numeric and integer fields into suitable data types.
- Excluded personal information and columns with no analytical value.
- Checked for missing values, duplicate records and invalid dates.
- Validated key identifiers and relationships between delivery-related fields.
- Investigated inconsistencies in discount rates, sales values and shipping durations while preserving the original recorded values.

### Data Validation Summary

- 180,519 records retained in the clean table.
- No duplicate order-item identifiers.
- No missing or blank values in the final 34-column clean table.
- No shipping dates earlier than order dates.

## SQL Analysis

SQL was used to explore operational and financial performance across the dataset.

The analysis covered the following areas:

- **Delivery Performance:** Compared actual and scheduled shipping durations and examined delivery outcomes.
- **Shipping Efficiency:** Evaluated delay patterns across shipping modes.
- **Geographic Performance:** Compared order volumes and delivery delays across markets, regions and countries.
- **Product & Department Performance:** Analysed sales, profit and order-item volumes across departments, categories and products.
- **Profitability Analysis:** Examined profit margins, loss-making order items and overall product profitability.
- **Discount Analysis:** Compared average profit per order item across discount bands and customer segments.

## Power BI Dashboard

An interactive six-page Power BI dashboard was developed to present the findings through KPIs, charts and business insights.

### Dashboard Pages

1. **Executive Overview** – Overall sales, profit, order volume and delivery performance.
2. **Delivery & Shipping Performance** – Shipping efficiency, delivery delays and shipping-mode comparisons.
3. **Geographic Performance** – Order distribution and delivery performance across markets, regions and countries.
4. **Product & Department Performance** – Sales and profitability across departments, product categories and individual products.
5. **Profitability & Discounts** – Profitability patterns, loss-making order items and discount-band analysis.
6. **Strategic Insights & Recommendations** – Key findings and suggested actions for operational and financial improvement.

### Dashboard Preview

#### 1. Executive Overview
![Executive Overview](screenshots/01-ExecutiveOverview.png)

#### 2. Delivery & Shipping Performance
![Delivery & Shipping Performance](screenshots/02-DeliveryShippingPerformance.png)

#### 3. Geographic Performance
![Geographic Performance](screenshots/03-GeographicPerformance.png)

#### 4. Product & Department Performance
![Product & Department Performance](screenshots/04-ProductDepartmentPerformance.png)

#### 5. Profitability & Discounts
![Profitability & Discounts](screenshots/05-ProfitabilityDiscounts.png)

#### 6. Strategic Insights & Recommendations
![Strategic Insights & Recommendations](screenshots/06-StrategicInsightsRecommendations.png)

## Key Findings

### Delivery & Shipping Performance
- 57.28% of order items had actual shipping durations exceeding scheduled durations.
- Average delivery delay among late order items was 1.62 days.
- First Class shipping recorded a 100% late-shipping rate, followed by Second Class at 79.73%.

### Geographic Performance
- Late-shipping rates were relatively consistent across the five markets, ranging from 56.81% to 57.69%.
- Western Europe recorded a 58.52% late-shipping rate across 27,109 order items.

### Product & Department Performance
- Fan Shop was the largest contributor to department sales and profit.
- Technology recorded the highest average profit per order item at 77.25, despite relatively low order-item volume.
- Three products recorded negative cumulative profit.

### Profitability & Discounts
- Overall average profit margin was 10.78%.
- 18.71% of order items were loss-making.
- Average profit per order item generally declined across higher discount bands, from 26.67 with no discount to 18.41 in the   21–25% discount band.

## Business Recommendations

Based on the analysis, the following actions are recommended:

1. **Improve Delivery Reliability:** Investigate fulfilment capacity, dispatch planning and carrier performance, particularly for First Class and Second Class shipping.
2. **Prioritise Geographic Improvements:** Begin investigating high-volume regions with above-average delay rates, including Western Europe.
3. **Protect Product Profitability:** Review pricing, product costs and supplier terms for products with negative cumulative profit.
4. **Evaluate Department Performance:** Assess high average profitability alongside order-item volume when identifying opportunities for growth.
5. **Strengthen Discount Decisions:** Review discount policies by product and customer segment, considering the impact on average profit per order item.

These recommendations are based on observed patterns in the dataset and should be investigated further before operational changes are implemented.

## Repository Structure

```text
supply-chain-operations-delivery-performance-intelligence/
│
├── sql/
│   ├── 01-TableCreation.sql
│   ├── 02-Cleaning.sql
│   ├── 03-CleanTable.sql
│   ├── 04-CheckingRelationships.sql
│   ├── 05-BusinessAnalysis.sql
│   └── README.md
│
├── power-bi/
│   ├── supply-chain-operations-delivery-performance-intelligence.pbix
│   └── README.md
│
├── screenshots/
│   ├── 01-ExecutiveOverview.png
│   ├── 02-DeliveryShippingPerformance.png
│   ├── 03-GeographicPerformance.png
│   ├── 04-ProductDepartmentPerformance.png
│   ├── 05-ProfitabilityDiscounts.png
│   ├── 06-StrategicInsightsRecommendations.png
│   └── README.md
│
├── documentation/
    └── Project-Methodology.md
│   └── README.md
│
└── README.md
```

## Metric Definitions & Analytical Notes

- **Late Delivery %:** Percentage of order items where actual shipping duration exceeded scheduled shipping duration.
- **Average Delivery Delay:** Average number of days beyond the scheduled shipping duration, calculated only for late order items.
- **Average Profit per Order Item:** Total profit divided by the number of order items.
- **Loss-making %:** Percentage of order items with negative recorded profit.
- **Average Profit by Discount Band:** Average recorded profit per order item within each discount band.

### Analytical Considerations

- The analysis is conducted at the order-item level; order-level and order-item-level metrics are distinguished.
- Shipping delay and the dataset's delivery-status classification are separate measures.
- Relationships between discount levels and profitability indicate associations, not necessarily causation.
- Products with negative cumulative profit are not necessarily loss-making on every individual order item.

## Project Status

**Analysis and dashboard development completed.**

Repository documentation and supporting project files are being organised for portfolio presentation.

## Project Documentation

For details on the project workflow, data preparation, validation, metric definitions and data limitations, see the [Project Methodology](documentation/Project-Methodology.md).
