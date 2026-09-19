-- SQL Cleaning / Staging Notes
-- Dialect: MySQL 8+
-- Adapt YEAR(), date arithmetic, and LIMIT if using another database.

-- Example table expected:
-- superstore_sales(
--   order_id, order_date, ship_date, ship_mode,
--   customer_id, customer_name, segment, country,
--   city, state, region, category, sub_category,
--   product_name, sales, quantity, discount, profit
-- )

-- 1. Check row count
SELECT COUNT(*) AS row_count
FROM superstore_sales;

-- 2. Check missing values
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN region IS NULL THEN 1 ELSE 0 END) AS missing_region,
    SUM(CASE WHEN sales IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS missing_profit
FROM superstore_sales;

-- 3. Review repeated order/product combinations.
-- Multiple rows can be legitimate when an order contains separate line items;
-- confirm against the source row identifier before deleting anything.
SELECT
    order_id,
    product_name,
    COUNT(DISTINCT order_date) AS order_dates,
    COUNT(DISTINCT sales) AS sales_values,
    COUNT(DISTINCT quantity) AS quantity_values,
    COUNT(*) AS record_count
FROM superstore_sales
GROUP BY order_id, product_name
HAVING COUNT(*) > 1;

-- 4. Review returns and other negative values separately.
SELECT *
FROM superstore_sales
WHERE sales < 0 OR quantity < 0 OR profit < 0;

-- 5. Check values that are structurally invalid or suspicious
SELECT *
FROM superstore_sales
WHERE order_date IS NULL
   OR ship_date < order_date
   OR (sales = 0 AND profit <> 0)
   OR discount < 0
   OR discount > 1;

-- 6. Check date range
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM superstore_sales;
