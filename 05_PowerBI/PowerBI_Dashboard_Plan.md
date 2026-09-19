# Power BI Dashboard Plan

## Page 1: Executive Overview

### KPI Cards
- Total Sales
- Total Profit
- Total Orders
- Total Quantity
- Profit Margin

### Visuals
- Monthly Sales Line Chart
- Sales by Region Column Chart
- Sales by Category Bar Chart
- Sales by Segment Bar Chart
- Top 10 Products Table

### Slicers
- Year
- Quarter
- Region
- Category
- Segment

## Page 2: Regional Performance

- Sales by Region
- Sales by State
- Quarterly Sales Trend
- Sales vs Profit by Region
- Category performance for selected region
- Regional detail table

## Page 3: Product & Profitability

- Sales by Sub-Category
- Profit by Sub-Category
- Sales vs Profit Scatter Chart
- Discount vs Profit Analysis
- Top 10 high-demand products
- Loss-making products table

## Suggested DAX Measures

```DAX
Total Sales = SUM(Superstore[Sales])

Total Profit = SUM(Superstore[Profit])

Total Quantity = SUM(Superstore[Quantity])

Total Orders = DISTINCTCOUNT(Superstore[Order ID])

Profit Margin = DIVIDE([Total Profit], [Total Sales], 0)

Average Order Value = DIVIDE([Total Sales], [Total Orders], 0)
```

## Dashboard Design Principles

- Use a clean white background.
- Keep KPI cards at the top.
- Use consistent number formats.
- Avoid excessive pie charts.
- Add clear titles that answer business questions.
- Include slicers on each page or use synced slicers.
- Add a text box explaining the simulated business question.
