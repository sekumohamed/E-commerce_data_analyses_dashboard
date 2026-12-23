# E-commerce_data_analyses_dashboard

An end-to-end analysis of 3,900 customer purchase records using Python, SQL Server and Power BI, exploring what customers buy, who buys it and how subscriptions and discounts relate to spending.

## Workflow

1. **Explore and clean (Python, pandas):** filled 37 missing review ratings with the category median, standardised column names, created `age_group` and `purchase_frequency_days`, and dropped `promo_code_used` (identical to `discount_applied`).
2. **Analyse (SQL Server):** answered business questions with aggregations, CTEs and window functions.
3. **Visualise (Power BI):** built an interactive dashboard.

## Questions explored

- Revenue by gender and age group
- Discount users who still spent at or above the average
- Top 5 products by review rating and by discount rate
- Standard vs Express shipping spend
- Subscribers vs non-subscribers
- Customer segments (New, Returning, Loyal)
- Top 3 products in each category

## Dashboard

Includes KPI cards (customer count, average purchase amount, average review rating), sales and revenue by category and age group, subscription split, and slicers for gender, category, subscription status and shipping type.

## Key figures

| Metric | Value |
|---|---|
| Total revenue | $233,081 |
| Average purchase | $59.76 |
| Top category | Clothing ($104,264) |
| Revenue from male customers | $157,890 (68%) |
| Subscribers | 1,053 of 3,900 (27%) |

Subscribers and non-subscribers spend almost the same per purchase ($59.49 vs $59.87).

## Limitations

- All subscribers in the data are male, so subscription comparisons are confounded with gender.
- The records have no purchase dates, so trends over time cannot be analysed.
- Findings are descriptive and do not show cause and effect.

## Repository structure

| File | Description |
|---|---|
| `customer_shopping_behavior.csv` | Raw dataset |
| `data exploration and cleaning.ipynb` | Cleaning and feature engineering |
| `queries.sql` | SQL analysis |
| `customer_shopping_analyses_dashboard.pbix` | Power BI dashboard |

## How to run

1. Clone the repository:
   ```bash
   git clone https://github.com/sekumohamed/E-commerce_data_analyses_dashboard.git
   ```
2. Install pandas and Jupyter (`pip install pandas notebook`), then run the notebook.
3. Save the cleaned data (`df.to_csv('customer_clean.csv', index=False)`) and import it into SQL Server as a table named `customer`.
4. Run the queries in `queries.sql`.
5. Open the `.pbix` file in Power BI Desktop.
