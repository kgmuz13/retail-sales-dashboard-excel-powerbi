# Excel & Power BI Guide — Retail Sales

## Excel workbook structure
1. `Raw_Data` — imported Kaggle CSV, converted to an Excel Table (Ctrl+T).
2. `Clean_Data` — Power Query steps: parse InvoiceDate, add `Sales = Quantity * UnitPrice`, add `IsCancelled` flag for InvoiceNo starting with 'C', filter Quantity > 0 for sales views.
3. `Pivot_Country` — PivotTable: Rows = Country, Values = Sum of Sales, Count of InvoiceNo; sort descending.
4. `Pivot_Product` — Rows = Description, Values = Sum of Sales and Sum of Quantity; Top 10 filter.
5. `Pivot_Month` — Rows = InvoiceDate grouped by Month, Values = Sum of Sales.
6. `Dashboard` — KPI cells linked to pivots (Total Sales, Orders, Avg Order Value), bar/line charts from the pivots, slicers for Country and Month.

Useful Excel formulas:
- Total sales: `=SUM(Clean_Data[Sales])`
- Orders: `=SUMPRODUCT(1/COUNTIF(...))` or use the PivotTable distinct count (Data Model).
- Avg order value: `= Total Sales / Orders`

## Power BI DAX measures
Table name assumed: `online_retail` with a `Sales` column added in Power Query.

```DAX
Total Sales = SUM(online_retail[Sales])

Orders = DISTINCTCOUNT(online_retail[InvoiceNo])

Customers = DISTINCTCOUNT(online_retail[CustomerID])

Avg Order Value = DIVIDE([Total Sales], [Orders])

Cancelled Value =
CALCULATE([Total Sales], LEFT(online_retail[InvoiceNo], 1) = "C")
```

## Dashboard layout
- KPI cards: Total Sales, Orders, Customers, Avg Order Value
- Bar chart: Total Sales by Country (Top 10)
- Bar chart: Total Sales by Description (Top 10 products)
- Line chart: Total Sales by Month
- Slicers: Country, Month
- Screenshot: `dashboard.png` in this folder
