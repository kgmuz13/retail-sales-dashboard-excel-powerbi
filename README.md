# Retail Sales Dashboard — Excel, Power BI, Python & SQL

Business Analyst portfolio project on online retail sales performance by country, product, customer and time.

![Retail dashboard](dashboard/dashboard.png)

## Business problem
Managers need to know where revenue comes from, which products and countries drive sales, how order value moves over time, and how returns/cancellations affect reported sales.

## Data source (real Kaggle dataset)
- E-Commerce Data (UCI Online Retail) — Kaggle: https://www.kaggle.com/datasets/carrie1/ecommerce-data
- Download the CSV from Kaggle into a local `data/` folder as `online_retail.csv` (raw data is not redistributed here; follow the dataset licence on Kaggle).
- Key fields: `InvoiceNo`, `StockCode`, `Description`, `Quantity`, `InvoiceDate`, `UnitPrice`, `CustomerID`, `Country`. Line sales = `Quantity * UnitPrice`.

## Tools
- **Excel** — cleaning, PivotTables, slicers and dashboard (`dashboard/excel_powerbi_guide.md`)
- **Power BI** — DAX measures and interactive dashboard (same guide)
- **Python (pandas)** — EDA and KPI checks (`python/retail_analysis.py`)
- **SQL** — sales KPI queries (`sql/retail_queries.sql`)

## KPIs
- Total sales, number of invoices (orders), unique customers
- Average order value = total sales / invoices
- Sales by country and top products by sales and quantity
- Monthly sales trend; cancelled invoices (InvoiceNo starting with 'C') tracked separately

## Method
1. Clean: parse `InvoiceDate`, remove missing CustomerID where customer analysis is needed, flag cancellations and non-positive quantities/prices.
2. Build Excel PivotTables for country/product/month summaries with slicers.
3. Reconcile KPIs in SQL and Python.
4. Present in Power BI with DAX measures and drill-down by country/product.

## Recommendations framework
- Focus marketing and stock on top revenue countries and products.
- Investigate high-return products and cancellation reasons.
- Track average order value and monthly trend for seasonality planning.

## Repository structure
- `dashboard/dashboard.png` — dashboard screenshot
- `dashboard/excel_powerbi_guide.md` — Excel steps and Power BI DAX
- `python/retail_analysis.py` — pandas EDA script
- `sql/retail_queries.sql` — SQL KPI queries
