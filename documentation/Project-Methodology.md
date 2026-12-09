# Project Methodology

## 1. Project Workflow

The project followed a structured analytical workflow using PostgreSQL and Microsoft Power BI.

The main stages were:

1. **Table Creation:** Created a raw staging table to import the source dataset.
2. **Data Exploration & Cleaning:** Examined missing values, duplicate identifiers, date fields, financial columns and other data-quality issues.
3. **Data Transformation:** Created a clean table with appropriately defined data types and selected analytical fields.
4. **Data Validation:** Compared the raw and clean tables to verify record counts, identifiers, financial values and shipping information.
5. **Business Analysis:** Used SQL queries to investigate delivery performance, shipping efficiency, geographic trends, product performance and profitability.
6. **Dashboard Development:** Used Power BI and DAX to develop an interactive six-page dashboard.
7. **Insights & Recommendations:** Translated analytical findings into practical business recommendations.

## 2. Data Preparation & Cleaning

The source dataset was initially imported into the `raw` schema, where the columns were stored as text.

A separate `clean` schema was created to prepare the data for analysis.

### Key Preparation Steps

- Created the `raw.supply_chain` staging table with text-based columns.
- Examined missing values, blank fields and duplicate order-item identifiers.
- Checked order and shipping date coverage and validated date sequences.
- Converted relevant columns into appropriate data types, including timestamps, integers, numeric values and identifiers.
- Used trimming to standardise text fields.
- Excluded personal information and columns that did not provide usable analytical value.
- Created the final `clean.supply_chain` table with 34 selected columns.

### Data Quality Considerations

- The source contained missing values in certain fields, including product descriptions.
- Customer personal information was excluded from the analytical table.
- Financial and discount-related inconsistencies were investigated during validation.
- Original recorded values were retained where discrepancies were identified rather than silently modifying the source data.

## 3. Data Validation & Relationship Checks

Validation queries were used to compare the cleaned table against the raw source and investigate potential inconsistencies.

### Validation Checks

- Compared raw and clean record counts.
- Checked uniqueness of order-item identifiers.
- Verified customer, product and product-category identifiers against their corresponding raw fields.
- Compared financial values between raw and clean tables.
- Checked actual and scheduled shipping-day values.
- Examined the relationship between delivery status and late-delivery risk.
- Compared recorded discount rates with calculated discount rates.
- Investigated differences between sales, discounts and order-item totals.

### Validation Findings

- The raw and clean tables retained 180,519 records.
- All order-item identifiers were unique.
- No missing or blank values remained in the selected clean-table columns.
- Financial and discount-related discrepancies were identified and investigated.
- Original recorded values were preserved rather than automatically overwritten.

The validation process helped establish consistency between the source data and the prepared analytical table while documenting discrepancies that could affect interpretation.

## 4. Business Analysis Approach

SQL queries were used to investigate key business areas at the order-item level.

### Delivery & Shipping Performance
- Compared actual shipping duration with scheduled shipping duration.
- Calculated late-shipping rates and average delivery delays.
- Evaluated shipping performance across different shipping modes.

### Geographic Performance
- Analysed order-item volumes across markets, regions and countries.
- Compared late-shipping rates across geographic locations.
- Considered order volumes alongside delay percentages.

### Product & Department Performance
- Evaluated sales and profit contributions by department and product category.
- Identified top-performing products by sales.
- Investigated products with negative cumulative profit.

### Profitability & Discounts
- Analysed overall profit, average profit per order item and profit margin.
- Examined loss-making order items across customer segments and markets.
- Compared average profit across discount bands.

## 5. Key Metric Definitions

| Metric | Definition |
|---|---|
| Total Order Items | Count of records in the clean table |
| Total Orders | Distinct count of order IDs |
| Total Sales | Sum of recorded sales values |
| Total Profit | Sum of recorded profit values |
| Average Profit per Order Item | Total profit divided by total order items |
| Late Order Items | Order items where actual shipping days exceeded scheduled shipping days |
| Late Delivery % | Late order items divided by total order items |
| Average Delivery Delay | Average difference between actual and scheduled shipping days for late order items |
| Loss-making Order Items | Order items with negative recorded profit |
| Loss-making % | Loss-making order items divided by total order items |
| Average Profit Margin | Total profit divided by total sales |

### Analytical Notes

- The analysis uses order items as its primary unit of measurement.
- Order counts and order-item counts represent different measures.
- Late-shipping calculations use actual versus scheduled shipping duration.
- Average delivery delay is calculated only for order items exceeding their scheduled shipping duration.
- Discount-band profitability reflects observed associations and does not establish causation.

## 6. Data Limitations & Considerations

The following data characteristics were considered during the analysis:

- **Missing Source Fields:** Product descriptions were entirely missing in the source dataset. Some other fields, including customer and order postal codes, also contained missing values.
- **Shipping Duration:** Some records had an actual shipping duration of zero days despite an elapsed time of approximately 12 hours. These recorded values were retained.
- **Financial Values:** Small discrepancies were identified between recorded sales, discounts and order-item totals. Original values were preserved.
- **Discount Rates:** Some recorded discount rates differed from calculated rates. The original recorded rates were retained for analysis.
- **Geographic Coordinates:** Latitude and longitude represent store locations and were not treated as customer or delivery destination coordinates.
- **Profitability:** Negative cumulative product profit does not necessarily mean that every order item for that product generated a loss.

These considerations were taken into account when interpreting the results and developing business recommendations.

## 7. Tools & Project Outputs

### Tools Used

- **PostgreSQL:** Data preparation, validation and business analysis.
- **Microsoft Power BI:** Dashboard development and data visualisation.
- **DAX:** Measures and calculated columns for analytical reporting.
- **GitHub:** Version-controlled project files and documentation.

### Project Deliverables

- Five SQL scripts covering table creation, cleaning, clean-table preparation, validation and business analysis.
- An interactive six-page Power BI dashboard.
- Dashboard screenshots presenting the key analytical findings.
- Project documentation covering methodology, metrics and data considerations.


