# Retail Sales & Inventory Analysis

## Business Analysis + Data Analytics Portfolio Project

An end-to-end retail analytics case study combining business requirements gathering, data cleaning, SQL analysis, and Power BI dashboard planning.

> **Project Type:** Simulated Business Case Study  
> **Dataset:** Public Superstore Sales Dataset  
> **Tools:** Excel, SQL, Power BI, DAX, Power Query, GitHub

## Business Problem

A simulated Regional Sales Manager has requested an investigation into a potential Q3 sales decline in a selected region. The objective is to identify the major contributors to changes in sales performance, including product categories, customer segments, profitability, discounts, and product demand.

## Objectives

- Analyze sales and profit trends.
- Compare regional and quarterly performance.
- Identify underperforming products and categories.
- Analyze customer segment contribution.
- Investigate discounts and profitability.
- Identify high-demand products for inventory monitoring.
- Design an interactive Power BI dashboard.
- Document business requirements and findings.

## Dataset Instructions

This repository uses a public Superstore dataset.

Recommended source:
- Kaggle Superstore datasets: https://www.kaggle.com/search?q=superstore%20sales
- Microsoft Power BI Retail Analysis sample: https://learn.microsoft.com/en-us/power-bi/create-reports/sample-retail-analysis

### Expected columns

Order ID, Order Date, Ship Date, Ship Mode, Customer ID, Customer Name, Segment, Country, City, State, Region, Category, Sub-Category, Product Name, Sales, Quantity, Discount, Profit.

### Setup

1. Download a Superstore CSV file from a public source.
2. Rename the file to `Sample_Superstore.csv`.
3. Place it inside `02_Dataset/`.
4. Confirm that dates, numeric columns, and headers are correctly recognized.
5. Load the file into Excel, SQL, or Power BI.

### Run the included demo

The repository includes a small, clearly labeled demo CSV so the analysis can be run without external software or credentials:

```text
python run_analysis.py
```

The demo uses Python's standard library and verifies the project workflow. Replace the demo data with the full public dataset for final business findings.

### Handoff instructions

Give the complete project folder to the next person and ask them to follow this order:

1. Open the folder in VS Code.
2. Verify that Python 3.10 or newer is installed.
3. Run `python run_analysis.py` from the project root to confirm the demo works.
4. Replace `02_Dataset/Sample_Superstore_Demo.csv` with the full dataset saved as `02_Dataset/Sample_Superstore.csv`.
5. Apply the cleaning checklist in `03_Data_Cleaning/Excel_PowerQuery_Cleaning_Notes.md`.
6. Load the cleaned table as `superstore_sales` and run `03_Data_Cleaning/SQL_Data_Quality_Checks.sql`.
7. Run the analysis in `04_SQL_Analysis/Retail_Sales_Analysis_Queries.sql` using MySQL 8+.
8. Use `05_PowerBI/PowerBI_Dashboard_Plan.md` to build the dashboard and complete the insights template.

The included demo is only a setup check. Its numbers must not be presented as findings from the public dataset.

## Workflow

Business Requirement
→ Dataset Collection
→ Data Cleaning
→ SQL Analysis
→ Data Modeling
→ DAX Measures
→ Power BI Dashboard
→ Business Insights

## Repository Structure

```text
01_Business_Requirements/  BRD
02_Dataset/                Dataset instructions
03_Data_Cleaning/          Cleaning checklist and SQL staging
04_SQL_Analysis/           Business analysis queries
05_PowerBI/                Dashboard plan and mockup
06_Insights/               Insights report template
07_Project_Documentation/  Project walkthrough
```

## Dashboard Pages

1. Executive Overview
2. Regional Performance
3. Product & Profitability

## KPIs

- Total Sales
- Total Profit
- Total Orders
- Total Quantity
- Average Order Value
- Profit Margin
- Sales Growth %
- Sales by Region
- Sales by Category

## Important Limitation

The standard Superstore dataset generally does not include actual stock-on-hand, reorder levels, or warehouse inventory. Therefore, this project treats quantity sold and product demand as inventory-monitoring indicators. Actual inventory analysis requires a separate inventory table.

## Author

Vibhav Joshi  
Aspiring Data Analyst | Business Analytics | SQL | Power BI
