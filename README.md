# Retail Sales Dashboard — Excel, Power BI, Python & SQL

Business Analyst portfolio project on retail sales and profit performance by region, category, segment and time.

![Retail dashboard](dashboard/dashboard.png)

## Business problem
Sales growth alone does not show profitability. This project tracks sales, profit, profit margin, discount impact and top/bottom products so managers can focus on profitable categories and fix loss-making discounting.

## Data source (real Kaggle dataset)
- Superstore Dataset — Kaggle: https://www.kaggle.com/datasets/vivek468/superstore-dataset-final
- Download the CSV from Kaggle into a local `data/` folder as `superstore.csv` (raw data is not redistributed here; follow the dataset licence on Kaggle).

## Tools
- **Excel** — cleaning, PivotTables, slicers and dashboard (`dashboard/excel_powerbi_guide.md`)
- **Power BI** — DAX measures and interactive dashboard (same guide)
- **Python (pandas)** — EDA and KPI checks (`python/retail_analysis.py`)
- **SQL** — sales/profit KPI queries (`sql/retail_queries.sql`)

## KPIs
- Total sales, total profit, profit margin % = profit / sales
- Orders and average order value
- Sales and profit by region, category, sub-category and segment
- Monthly sales trend and discount vs profit relationship

## Method
1. Clean dates and numeric fields; check missing values and duplicates.
2. Build Excel PivotTables for region/category/segment summaries with slicers.
3. Reconcile KPIs in SQL and Python.
4. Present in Power BI with DAX measures and drill-down by category.

## Recommendations framework
- Protect high-margin categories; review deep discounts on loss-making sub-categories.
- Replicate practices from the most profitable regions/segments.
- Monitor margin alongside sales in monthly reviews, not sales alone.

## Repository structure
- `dashboard/dashboard.png` — dashboard screenshot
- `dashboard/excel_powerbi_guide.md` — Excel steps and Power BI DAX
- `python/retail_analysis.py` — pandas EDA script
- `sql/retail_queries.sql` — SQL KPI queries
