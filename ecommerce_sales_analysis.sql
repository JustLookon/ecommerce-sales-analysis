/*
E-COMMERCE SALES ANALYSIS
SQL queries extracted from ecommerce_analysis.ipynb

Prerequisite:
- The SQLite database must contain the cleaned `sales` table.
- In the notebook, this table is created with:
      d_clean.to_sql("sales", conn, if_exists="replace", index=False)

This file contains SQL only. It does not contain Python/pandas code or query outputs.
*/

-- =========================================================
-- 1. CATEGORY ANALYSIS
-- =========================================================

-- Net sales by category
SELECT
    Category,
    SUM(Net_Sales) AS total_net_sales
FROM sales
GROUP BY Category
ORDER BY total_net_sales DESC;


-- Category summary: sales, orders and quantity
SELECT
    Category,
    SUM(Net_Sales) AS total_net_sales,
    COUNT(Order_ID) AS num_orders,
    SUM(Quantity) AS total_quantity
FROM sales
GROUP BY Category
ORDER BY total_net_sales DESC;


-- Revenue per quantity for each category
SELECT
    Category,
    SUM(Net_Sales) / SUM(Quantity) AS revenue_per_quantity
FROM sales
GROUP BY Category
ORDER BY revenue_per_quantity DESC;


-- Category summary with revenue per unit
SELECT
    Category,
    SUM(Quantity) AS units,
    COUNT(Order_ID) AS num_orders,
    SUM(Net_Sales) AS total_sales,
    SUM(Net_Sales) / SUM(Quantity) AS revenue_per_unit
FROM sales
GROUP BY Category
ORDER BY total_sales DESC;


-- =========================================================
-- 2. REGION ANALYSIS
-- =========================================================

-- Which region has the highest number of orders?
SELECT
    Region,
    COUNT(Order_ID) AS count_orders
FROM sales
GROUP BY Region
ORDER BY count_orders DESC;


-- Average order value by region
SELECT
    Region,
    SUM(Net_Sales) / COUNT(Order_ID) AS avg_order_value
FROM sales
GROUP BY Region
ORDER BY avg_order_value DESC;


-- Total quantity by region
SELECT
    Region,
    SUM(Quantity)
FROM sales
GROUP BY Region
ORDER BY SUM(Quantity) DESC;


-- Regional summary: units, orders, sales and revenue per unit
SELECT
    Region,
    SUM(Quantity) AS units,
    COUNT(Order_ID) AS num_orders,
    SUM(Net_Sales) AS total_sales,
    SUM(Net_Sales) / SUM(Quantity) AS revenue_per_unit
FROM sales