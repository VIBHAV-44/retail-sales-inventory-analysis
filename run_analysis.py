"""Run a small local retail analysis demo with only the Python standard library."""

from __future__ import annotations

import csv
import sqlite3
from pathlib import Path

ROOT = Path(__file__).parent
DATA_FILE = ROOT / "02_Dataset" / "Sample_Superstore_Demo.csv"


def load_data(connection: sqlite3.Connection) -> None:
    with DATA_FILE.open(newline="", encoding="utf-8") as csv_file:
        rows = csv.DictReader(csv_file)
        connection.executemany(
            """
            INSERT INTO superstore_sales (
                order_id, order_date, region, state, category, sub_category,
                product_name, segment, sales, quantity, discount, profit
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """,
            (
                (
                    row["Order ID"],
                    row["Order Date"],
                    row["Region"],
                    row["State"],
                    row["Category"],
                    row["Sub-Category"],
                    row["Product Name"],
                    row["Segment"],
                    float(row["Sales"]),
                    int(row["Quantity"]),
                    float(row["Discount"]),
                    float(row["Profit"]),
                )
                for row in rows
            ),
        )


def run() -> None:
    connection = sqlite3.connect(":memory:")
    connection.row_factory = sqlite3.Row
    connection.executescript(
        """
        CREATE TABLE superstore_sales (
            order_id TEXT NOT NULL,
            order_date TEXT NOT NULL,
            region TEXT NOT NULL,
            state TEXT NOT NULL,
            category TEXT NOT NULL,
            sub_category TEXT NOT NULL,
            product_name TEXT NOT NULL,
            segment TEXT NOT NULL,
            sales REAL NOT NULL,
            quantity INTEGER NOT NULL,
            discount REAL NOT NULL,
            profit REAL NOT NULL
        );
        """
    )
    load_data(connection)

    kpis = connection.execute(
        """
        SELECT
            ROUND(SUM(sales), 2) AS total_sales,
            ROUND(SUM(profit), 2) AS total_profit,
            SUM(quantity) AS total_quantity,
            COUNT(DISTINCT order_id) AS total_orders,
            ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS margin_pct
        FROM superstore_sales
        """
    ).fetchone()
    regions = connection.execute(
        """
        SELECT region, ROUND(SUM(sales), 2) AS sales,
               ROUND(SUM(profit), 2) AS profit
        FROM superstore_sales
        GROUP BY region
        ORDER BY sales DESC
        """
    ).fetchall()
    products = connection.execute(
        """
        SELECT product_name, SUM(quantity) AS quantity,
               ROUND(SUM(sales), 2) AS sales,
               ROUND(SUM(profit), 2) AS profit
        FROM superstore_sales
        GROUP BY product_name
        ORDER BY quantity DESC, sales DESC
        LIMIT 3
        """
    ).fetchall()

    print("Retail Sales Analysis Demo")
    print("=" * 27)
    print(f"Rows analyzed: {connection.execute('SELECT COUNT(*) FROM superstore_sales').fetchone()[0]}")
    print(f"Total sales: ${kpis['total_sales']:,.2f}")
    print(f"Total profit: ${kpis['total_profit']:,.2f}")
    print(f"Total quantity: {kpis['total_quantity']}")
    print(f"Total orders: {kpis['total_orders']}")
    print(f"Profit margin: {kpis['margin_pct']:.2f}%")
    print("\nRegional performance")
    for region in regions:
        print(f"- {region['region']}: sales ${region['sales']:,.2f}, profit ${region['profit']:,.2f}")
    print("\nTop-demand products")
    for product in products:
        print(f"- {product['product_name']}: {product['quantity']} units, sales ${product['sales']:,.2f}")


if __name__ == "__main__":
    run()
