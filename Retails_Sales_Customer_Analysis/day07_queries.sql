CREATE DATABASE sales_db;
USE sales_db;
CREATE TABLE customers(cust_id INT PRIMARY KEY, cust_name VARCHAR(100) NOT NULL, city VARCHAR(50), segment VARCHAR(30));

CREATE TABLE products(product_id INT PRIMARY KEY, product_name VARCHAR(100) NOT NULL, category VARCHAR(50), unit_price DECIMAL(10, 2));

CREATE TABLE orders(order_id INT PRIMARY KEY, cust_id INT, product_id INT, quantity INT, order_amount DECIMAL(10, 2), order_date DATE,
FOREIGN KEY (cust_id) REFERENCES customers(cust_id), FOREIGN KEY (product_id) R

CREATE TABLE employees(emp_id INT, emp_name VARCHAR(100) NOT NULL, department VARCHAR(50), salary DECIMAL(10,2), hire_date DATE);
EFERENCES products(product_id));

INSERT INTO customers VALUES(1, 'Amit Shinde', 'Pune', 'Retail'), (2, 'Sneha Patil', 'Mumbai', 'Corporate'), (3, 'Rohan Deshmukh', 'Pune', 'Retail'),
(4, 'Pooja Kadam', 'Nagpur', 'Wholesale'), (5, 'Vikram Joshi', 'Pune', 'Corporate');

INSERT INTO products VALUES(101, 'Laptop Stand', 'Accessories', 1500.00), (102, 'Mechanical Keyboard', 'Electronics', 4500.00), 
(103, 'Office Chair', 'Furniture', 8500.00), (104, 'USB-C Hub', 'Accessories', 2200.00), (105, 'Monitor 24 Inch', 'Electronics', 12500.00);

INSERT INTO orders VALUES(1001, 1, 103, 1, 8500.00, '2026-02-01'), (1002, 2, 105, 1, 12500.00, '2026-02-02'), (1003, 3, 102, 1, 4500.00, '2026-02-03'),
(1004, 1, 101, 2, 3000.00, '2026-02-04'), (1005, 4, 103, 2, 17000.00, '2026-02-05'), (1006, 5, 104, 3, 6600.00, '2026-02-06'), 
(1007, 2, 102, 2, 9000.00, '2026-02-07'), (1008, 3, 105, 1, 12500.00, '2026-02-08');

SELECT *FROM customers;
SELECT *FROM products;
SELECT *FROM orders;

# Find customers from Pune
SELECT cust_id, cust_name, city FROM customers WHERE city = 'Pune';

# Find orders above 5000
SELECT order_id, cust_id, product_id, order_amount FROM orders WHERE order_amount > 5000;

# Find unique cities using DISTINCT
SELECT DISTINCT category FROM products;

# Find products priced 
SELECT product_name, category, unit_price FROM products WHERE unit_price > 3000 ORDER BY unit_price DESC;

#List orders
SELECT order_id, order_amount, order_date FROM orders ORDER BY order_amount DESC;

# Calculate total sales
SELECT SUM(order_amount) AS total_sales FROM orders;

# Calculate average order values
SELECT AVG(order_amount) AS avg_order_value FROM orders;

# Find maximum and minimum order amount
SELECT MAX(order_amount) AS highest_order, MIN(order_amount) AS lowest_order FROM orders;

# Count total no of orders
SELECT COUNT(*) AS total_orders FROM orders;

# Count customers per city
SELECT city, COUNT(*) AS customer_count FROM cuatomers GROUP BY city;

# Total sales per product using
SELECT product_id, SUM(order_amount) AS product_sales FROM orders GROUP BY product_id ORDER  BY product_sales DESC;

# Find top products by
SELECT p.product_name, SUM(o.order_amount) AS total_revenue FROM orders o JOIN products p ON o.product_id = p.product_id GROUP BY p.product_id, p.product_name ORDER BY total_revenue DESC; 

# Total sales per customer
SELECT c.cust_name, c.city, SUM(o.order_amount) AS total_spent FROM orders o JOIN customers c ON o.cust_id = c.cust_id GROUP BY c.cust_id,
c.cust_name, c.city ORDER BY total_spent DESC;

# Cities with total order value above 10,000 using GROUP BY and HAVING
SELECT c.city, SUM(o.order_amount) AS city_sales FROM orders o JOIN customers c ON o.cust_id = c.cust_id GROUP BY c.city 
HAVING SUM(o.order_amount) > 10000;

# Products ordered more than 1 unit in total using HAVING
SELECT product_id, SUM(quantity) AS total_qty FROM orders GROUP BY product_id HAVING SUM(quantity) > 1;

# Categorize orders by size using CASE
SELECT order_id, order_amount, CASE WHEN order_amount >= 10000 THEN 'High Value' WHEN order_amount >= 5000 THEN 'Medium Value'
ELSE 'Low Value' END AS order_tier FROM orders;

# Categorize customers by city focus (Pune vs Other) using CASE
SELECT cust_name, city, CASE WHEN city = 'Pune' THEN 'Local (Pune)' ELSE 'Outside Pune' END AS location_type FROM customers; 