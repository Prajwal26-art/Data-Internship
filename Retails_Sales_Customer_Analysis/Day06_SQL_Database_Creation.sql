CREATE DATABASE IF NOT EXISTS retail_analytics_db;
USE retail_analytics_db;

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales (OrderID VARCHAR(30) PRIMARY KEY,
	OrderDate DATE, CustomerID VARCHAR(30), 
    CustomerSegment VARCHAR(50), 
    Region VARCHAR(30),
    city VARCHAR(60), 
    SalesChannel VARCHAR(40),
    PaymentMethod VARCHAR(40),
    ProductCategory VARCHAR(60),
    ProductName VARCHAR(120),
    Quantity INT,
    UnitPrice DECIMAL(12, 2),
    UnitCost DECIMAL(12, 2),
    DiscountPercent DECIMAL(6, 2),
    GrossSales DECIMAL(14, 2),
    DiscountAmount DECIMAL(14, 2),
    SalesAmount DECIMAL(14, 2),
    CostAmount DECIMAL(14, 2),
    Profit DECIMAL(14, 2),
    ShippingFee DECIMAL(10, 2),
    Returned VARCHAR(10),
    ReturnReason VARCHAR(100),
    DeliveryDays INT,
    CustomerRating DECIMAL(4, 2),
    IsLossOrder TINYINT DEFAULT 0,
    INDEX idx_order_date (OrderDate),
    INDEX idx_category (ProductCategory),
    INDEX idx_region (Region),
    INDEX idx_customer (CustomerID)
);

SELECT COUNT(*) AS total_rows, COUNT(DISTINCT OrderID) AS unique_orders, MIN(OrderDate)
 AS min_date, MAX(OrderDate) AS max_date FROM retail_sales;
 
SELECT ROUND(SUM(SalesAmount), 2) AS total_sales, ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) / NULLIF(SUM(SalesAmount), 0) * 100, 2) AS profit_margin_pct, 
ROUND(SUM(SalesAmount) / NULLIF(COUNT(DISTINCT OrderID), 0), 2) AS aov, 
ROUND(SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100, 2) AS return_rate_pct,
ROUND(AVG(CustomerRating), 2) AS avg_rating FROM retail_sales;

SELECT ProductCategory,
    COUNT(*) AS orders_count,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / NULLIF(SUM(SalesAmount), 0) * 100, 2) AS margin_pct
FROM retail_sales
GROUP BY ProductCategory
ORDER BY total_sales DESC;
