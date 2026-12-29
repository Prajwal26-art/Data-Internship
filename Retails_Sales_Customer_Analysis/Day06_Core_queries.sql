USE retail_analytics_db;

-- 1. Row count, uniquenss & date range check
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT OrderID) AS unique_orders, MIN(OrderDate)
 AS min_date, MAX(OrderDate) AS max_date FROM retail_sales;
 
-- 2. Core KPIs (Python parity check)
SELECT ROUND(SUM(SalesAmount), 2) AS total_sales, ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) / NULLIF(SUM(SalesAmount), 0) * 100, 2) AS profit_margin_pct, 
ROUND(SUM(SalesAmount) / NULLIF(COUNT(DISTINCT OrderID), 0), 2) AS aov, 
ROUND(SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100, 2) AS return_rate_pct,
ROUND(AVG(CustomerRating), 2) AS avg_rating FROM retail_sales;

-- 3 Product category summary
SELECT ProductCategory,
    COUNT(*) AS orders_count,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / NULLIF(SUM(SalesAmount), 0) * 100, 2) AS margin_pct
FROM retail_sales
GROUP BY ProductCategory
ORDER BY total_sales DESC;

-- 4. Loss-making orders & null/blank sanity check
SELECT
    COUNT(*) AS loss_orders,
    ROUND(SUM(Profit), 2) AS total_loss
FROM retail_sales
WHERE Profit < 0;

SELECT
    SUM(CASE WHEN OrderID IS NULL OR OrderID = '' THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS null_order_date,
    SUM(CASE WHEN SalesAmount IS NULL THEN 1 ELSE 0 END) AS null_sales
FROM retail_sales;