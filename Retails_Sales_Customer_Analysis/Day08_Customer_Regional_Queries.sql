USE retail_analytics_db;

-- 1. Regional performance (revenue, profit, margin, returns, loss orders)
SELECT
    Region,
    COUNT(*) AS orders_count,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    ROUND(SUM(SalesAmount) / SUM(SUM(SalesAmount)) OVER () * 100, 2) AS sales_share_pct,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / NULLIF(SUM(SalesAmount), 0) * 100, 2) AS margin_pct,
    ROUND(SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100, 2) AS return_rate_pct,
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END) AS loss_orders,
    RANK() OVER (ORDER BY SUM(SalesAmount) DESC) AS region_rank
FROM retail_sales
GROUP BY Region
ORDER BY total_sales DESC;

-- 2. Top cities inside each region (by sales)
WITH city_perf AS (
    SELECT
        Region,
        City,
        COUNT(*) AS orders_count,
        ROUND(SUM(SalesAmount), 2) AS total_sales,
        ROUND(SUM(Profit), 2) AS total_profit,
        DENSE_RANK() OVER (
            PARTITION BY Region
            ORDER BY SUM(SalesAmount) DESC
        ) AS city_rank_in_region
    FROM retail_sales
    GROUP BY Region, City
)
SELECT *
FROM city_perf
WHERE city_rank_in_region <= 3
ORDER BY Region, city_rank_in_region;

-- 3. Customer segment performance
SELECT
    CustomerSegment,
    COUNT(DISTINCT CustomerID) AS customers_count,
    COUNT(*) AS orders_count,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / NULLIF(SUM(SalesAmount), 0) * 100, 2) AS margin_pct,
    ROUND(SUM(SalesAmount) / NULLIF(COUNT(DISTINCT CustomerID), 0), 2) AS revenue_per_customer
FROM retail_sales
GROUP BY CustomerSegment
ORDER BY total_sales DESC;

-- 4. Top 15 customers by revenue (with rank & repeat order check)
SELECT
    CustomerID,
    ANY_VALUE(CustomerSegment) AS CustomerSegment,
    ANY_VALUE(Region) AS Region,
    COUNT(*) AS orders_count,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(CustomerRating), 2) AS avg_rating,
    DENSE_RANK() OVER (ORDER BY SUM(SalesAmount) DESC) AS revenue_rank
FROM retail_sales
GROUP BY CustomerID
ORDER BY total_sales DESC
LIMIT 15;

-- 5. Sales channel & payment method breakdown
SELECT
    SalesChannel,
    PaymentMethod,
    COUNT(*) AS orders_count,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / NULLIF(SUM(SalesAmount), 0) * 100, 2) AS margin_pct
FROM retail_sales
GROUP BY SalesChannel, PaymentMethod
ORDER BY total_sales DESC;
