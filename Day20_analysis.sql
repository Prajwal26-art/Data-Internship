CREATE DATABASE sale;
USE sale;

CREATE DATABASE IF NOT EXISTS sale;
USE sale;

DROP TABLE IF EXISTS sales_data;

CREATE TABLE sales_data (
    order_id INT PRIMARY KEY,
    region VARCHAR(20),
    category VARCHAR(30),
    units_sold INT,
    unit_price DECIMAL(10, 2),
    discount_pct INT,
    revenue DECIMAL(12, 2)
);
SELECT COUNT(*)  FROM sales_data;

-- 1. Total orders ani total revenue
SELECT
    COUNT(order_id) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales_data;

-- 2. Category-wise total revenue ani average order value
SELECT
    category,
    COUNT(order_id) AS orders_count,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS avg_order_revenue
FROM sales_data
GROUP BY category
ORDER BY total_revenue DESC;

-- 3. Region-wise performance
SELECT
    region,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(discount_pct), 2) AS avg_discount_pct
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;

-- 4. Discount slabs nusar revenue
SELECT
    CASE
        WHEN discount_pct = 0 THEN 'No Discount'
        WHEN discount_pct <= 10 THEN 'Low Discount (1-10%)'
        ELSE 'High Discount (>10%)'
    END AS discount_bucket,
    COUNT(order_id) AS orders_count,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales_data
GROUP BY discount_bucket
ORDER BY total_revenue DESC;

-- 5. Top 5 highest revenue orders
SELECT
    order_id,
    region,
    category,
    units_sold,
    unit_price,
    discount_pct,
    ROUND(revenue, 2) AS revenue
FROM sales_data
ORDER BY revenue DESC
LIMIT 5;

SELECT * FROM sales_data;
DESC sales_data;