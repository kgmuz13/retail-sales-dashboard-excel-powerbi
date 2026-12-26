"""Online retail sales EDA.
Dataset: Kaggle E-Commerce Data (UCI Online Retail)
https://www.kaggle.com/datasets/carrie1/ecommerce-data
Place the CSV at data/online_retail.csv and run:
    python python/retail_analysis.py
"""
import pandas as pd

DATA_PATH = "data/online_retail.csv"


def load_data(path=DATA_PATH):
    df = pd.read_csv(path, encoding="ISO-8859-1")
    df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])
    df["Sales"] = df["Quantity"] * df["UnitPrice"]
    df["IsCancelled"] = df["InvoiceNo"].astype(str).str.startswith("C")
    return df


def main():
    df = load_data()
    sales = df[(~df["IsCancelled"]) & (df["Quantity"] > 0) & (df["UnitPrice"] > 0)]
    print(f"Rows: {len(df)}  Sales rows: {len(sales)}")
    print(f"Total sales: {sales['Sales'].sum():,.2f}")
    print(f"Orders: {sales['InvoiceNo'].nunique()}")
    print(f"Customers: {sales['CustomerID'].nunique()}")
    print(f"Avg order value: {sales['Sales'].sum() / sales['InvoiceNo'].nunique():,.2f}")
    print("\nSales by country (top 10)")
    print(sales.groupby("Country")["Sales"].sum().sort_values(ascending=False).head(10).round(2))
    print("\nTop products by sales")
    print(sales.groupby(["StockCode", "Description"])["Sales"].sum().sort_values(ascending=False).head(10).round(2))
    sales = sales.assign(month=sales["InvoiceDate"].dt.to_period("M"))
    print("\nMonthly sales")
    print(sales.groupby("month")["Sales"].sum().round(2))
    cancelled = df[df["IsCancelled"]]
    print(f"\nCancelled invoices: {cancelled['InvoiceNo'].nunique()}  Value: {cancelled['Sales'].sum():,.2f}")


if __name__ == "__main__":
    main()
