-- Retail sales KPI queries
-- Dataset: Kaggle E-Commerce Data (UCI Online Retail), carrie1/ecommerce-data
-- Load the CSV into a table named online_retail first.
-- Cancelled invoices have InvoiceNo starting with 'C'.

-- 1. Headline KPIs (excluding cancellations)
SELECT ROUND(SUM(Quantity * UnitPrice), 2) AS total_sales,
       COUNT(DISTINCT InvoiceNo) AS orders,
       COUNT(DISTINCT CustomerID) AS customers,
       ROUND(SUM(Quantity * UnitPrice) / COUNT(DISTINCT InvoiceNo), 2) AS avg_order_value
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%' AND Quantity > 0 AND UnitPrice > 0;

-- 2. Sales by country
SELECT Country,
       ROUND(SUM(Quantity * UnitPrice), 2) AS sales,
       COUNT(DISTINCT InvoiceNo) AS orders
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%' AND Quantity > 0
GROUP BY Country
ORDER BY sales DESC;

-- 3. Top 10 products by sales
SELECT StockCode, Description,
       SUM(Quantity) AS units_sold,
       ROUND(SUM(Quantity * UnitPrice), 2) AS sales
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%' AND Quantity > 0
GROUP BY StockCode, Description
ORDER BY sales DESC
LIMIT 10;

-- 4. Monthly sales trend
SELECT DATE_TRUNC('month', InvoiceDate) AS sales_month,
       ROUND(SUM(Quantity * UnitPrice), 2) AS sales,
       COUNT(DISTINCT InvoiceNo) AS orders
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%' AND Quantity > 0
GROUP BY sales_month
ORDER BY sales_month;

-- 5. Cancellations / returns value
SELECT COUNT(DISTINCT InvoiceNo) AS cancelled_invoices,
       ROUND(SUM(Quantity * UnitPrice), 2) AS cancelled_value
FROM online_retail
WHERE InvoiceNo LIKE 'C%';
