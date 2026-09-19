-- Retail Sales & Inventory Analysis Queries
-- Dialect: MySQL 8+
-- For another database, replace YEAR(), QUARTER(), and LIMIT with its equivalents.

-- 1. Overall KPIs
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    100.0 * SUM(profit) / NULLIF(SUM(sales), 0) AS profit_margin_pct
FROM superstore_sales;

-- 2. Sales by region
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;












-- 3. Quarterly sales (MySQL-style)
SELECT
    YEAR(order_date) AS sales_year,
    QUARTER(order_date) AS sales_quarter,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY YEAR(order_date), QUARTER(order_date)
ORDER BY sales_year, sales_quarter;

-- 4. Region and quarter performance
SELECT
    region,
    YEAR(order_date) AS sales_year,
    QUARTER(order_date) AS sales_quarter,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY region, YEAR(order_date), QUARTER(order_date)
ORDER BY region, sales_year, sales_quarter;

-- 5. Category performance
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    100.0 * SUM(profit) / NULLIF(SUM(sales), 0) AS profit_margin_pct
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;

-- 6. Region with the lowest profit margin
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    100.0 * SUM(profit) / NULLIF(SUM(sales), 0) AS profit_margin_pct
FROM superstore_sales
GROUP BY region
HAVING SUM(sales) <> 0
ORDER BY profit_margin_pct ASC
LIMIT 1;

-- 7. Sub-categories with negative profit
SELECT
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- 8. Top 10 high-demand products
SELECT
    product_name,
    SUM(quantity) AS total_quantity_sold,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY product_name
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- 9. Discount and profitability by category
SELECT
    category,
    AVG(discount) AS average_discount,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    100.0 * SUM(profit) / NULLIF(SUM(sales), 0) AS profit_margin_pct
FROM superstore_sales
GROUP BY category
ORDER BY average_discount DESC;

-- 10. Segment performance
SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- 11. State-level performance
SELECT
    state,
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY state, region
ORDER BY total_sales DESC;

-- 12. State contributors to the latest Q3 versus Q2 change
-- This compares all regions in the latest year so no hard-coded region is required.
WITH latest_year AS (
    SELECT MAX(YEAR(order_date)) AS sales_year
    FROM superstore_sales
),
state_quarters AS (
    SELECT
        region,
        state,
        SUM(CASE WHEN QUARTER(order_date) = 2 THEN sales ELSE 0 END) AS q2_sales,
        SUM(CASE WHEN QUARTER(order_date) = 3 THEN sales ELSE 0 END) AS q3_sales
    FROM superstore_sales
    WHERE YEAR(order_date) = (SELECT sales_year FROM latest_year)
    GROUP BY region, state
)
SELECT
    region,
    state,
    q2_sales,
    q3_sales,
    q3_sales - q2_sales AS sales_change,
    100.0 * (q3_sales - q2_sales) / NULLIF(q2_sales, 0) AS sales_change_pct
FROM state_quarters
WHERE q3_sales < q2_sales
ORDER BY sales_change ASC;

-- 13. Products with high sales but below-average profit margin
WITH product_performance AS (
    SELECT
        product_name,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0) AS profit_margin_pct
    FROM superstore_sales
    GROUP BY product_name
),
overall_performance AS (
    SELECT
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0) AS overall_margin_pct
    FROM superstore_sales
)
SELECT
    product_name,
    total_sales,
    total_profit,
    profit_margin_pct,
    overall_margin_pct
FROM product_performance
CROSS JOIN overall_performance
WHERE total_sales > 0
  AND profit_margin_pct < overall_margin_pct
ORDER BY total_sales DESC
LIMIT 10;
