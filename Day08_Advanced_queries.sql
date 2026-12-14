CREATE DATABASE sales_dbs;
USE sales_dbs;
CREATE TABLE customers(cust_id INT PRIMARY KEY, cust_name VARCHAR(100) NOT NULL, city VARCHAR(50), segment VARCHAR(30));

CREATE TABLE products(product_id INT PRIMARY KEY, product_name VARCHAR(100) NOT NULL, category VARCHAR(50), unit_price DECIMAL(10, 2));

CREATE TABLE orders(order_id INT PRIMARY KEY, cust_id INT, product_id INT, quantity INT, order_amount DECIMAL(10, 2), order_date DATE,
FOREIGN KEY (cust_id) REFERENCES customers(cust_id), FOREIGN KEY (product_id) REFERENCES products(product_id));

CREATE TABLE employees(emp_id INT, emp_name VARCHAR(100) NOT NULL, department VARCHAR(50), salary DECIMAL(10,2), hire_date DATE);

INSERT INTO customers VALUES(1, 'Amit Shinde', 'Pune', 'Retail'), (2, 'Sneha Patil', 'Mumbai', 'Corporate'), (3, 'Rohan Deshmukh', 'Pune', 'Retail'),
(4, 'Pooja Kadam', 'Nagpur', 'Wholesale'), (5, 'Vikram Joshi', 'Pune', 'Corporate');

INSERT INTO products VALUES(101, 'Laptop Stand', 'Accessories', 1500.00), (102, 'Mechanical Keyboard', 'Electronics', 4500.00), 
(103, 'Office Chair', 'Furniture', 8500.00), (104, 'USB-C Hub', 'Accessories', 2200.00), (105, 'Monitor 24 Inch', 'Electronics', 12500.00);

INSERT INTO orders VALUES(1001, 1, 103, 1, 8500.00, '2026-02-01'), (1002, 2, 105, 1, 12500.00, '2026-02-02'), (1003, 3, 102, 1, 4500.00, '2026-02-03'),
(1004, 1, 101, 2, 3000.00, '2026-02-04'), (1005, 4, 103, 2, 17000.00, '2026-02-05'), (1006, 5, 104, 3, 6600.00, '2026-02-06'), 
(1007, 2, 102, 2, 9000.00, '2026-02-07'), (1008, 3, 105, 1, 12500.00, '2026-02-08');

INSERT INTO employees VALUES(101, 'Aarav Kulkarni', 'Analytics', 85700, '2025-01-10'), (102, 'Meera Deshpande', 'Analytics', 95000, '2022-05-15'), 
(103, 'Karan Joshi', 'Analytics', 90000, '2024-09-02'), (104, 'Neha Pawar', 'Sales', 74000, '2025-07-17'), (105, 'Rohan More', 'Engineering', 98500, '2026-03-20'); 

-- INNER JOIN - Orders with customer and product details
SELECT o.order_id, c.cust_name, c.city, p.product_name, p.category, o.quantity, o.order_amount, o.order_date FROM orders o
INNER JOIN customers c ON o.cust_id = c.cust_id INNER JOIN products p ON o.product_id = p.product_id;

--  LEFT JOIN - All customers including those with zero orders
SELECT c.cust_id, c.cust_name, c.city, COUNT(o.order_id) AS total_orders, COALESCE(SUM(o.order_amount), 0) AS total_spent FROM customers c
LEFT JOIN orders o ON c.cust_id = o.cust_id GROUP BY c.cust_id, c.cust_name, c.city;

--  LEFT JOIN - All products including unsold products
SELECT p.product_id, p.product_name, p.category, COALESCE(SUM(o.quantity), 0) AS units_sold, COALESCE(SUM(o.order_amount), 0) AS revenue FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id GROUP BY p.product_id, p.product_name, p.category;

--  LEFT JOIN - Find customers who have never placed an order
SELECT c.cust_id, c.cust_name, c.city FROM customers c LEFT JOIN orders o ON c.cust_id = o.cust_id WHERE o.order_id IS NULL;

-- Subquery - Orders with amount above overall average order value
SELECT order_id, cust_id, order_amount FROM orders WHERE order_amount > (SELECT AVG(order_amount) FROM orders);

-- Customers who placed at least one order above 10,000
SELECT cust_id, cust_name, city FROM customers WHERE cust_id IN (SELECT DISTINCT cust_id FROM orders WHERE order_amount > 10000);

--  Customer total spend and average spend comparison
WITH customer_spend AS (SELECT c.cust_id, c.cust_name, c.city, COALESCE(SUM(o.order_amount), 0) AS total_revenue FROM customers c LEFT JOIN orders o ON c.cust_id = o.cust_id
GROUP BY c.cust_id, c.cust_name, c.city) SELECT cust_id, cust_name, city, total_revenue, ROUND(AVG(total_revenue) OVER (), 2) AS avg_customer_revenue
FROM customer_spend ORDER BY total_revenue DESC;

--  Top 3 customers by total spending (using CTE)
WITH top_cust AS (SELECT c.cust_id, c.cust_name, c.city, SUM(o.order_amount) AS total_spent FROM customers c INNER JOIN orders o ON c.cust_id = o.cust_id
GROUP BY c.cust_id, c.cust_name, c.city) SELECT * FROM top_cust ORDER BY total_spent DESC LIMIT 3;

--  Customer ranking by total revenue (ROW_NUMBER, RANK, DENSE_RANK)
SELECT c.cust_id, c.cust_name, COALESCE(SUM(o.order_amount), 0) AS total_revenue, ROW_NUMBER() OVER (ORDER BY COALESCE(SUM(o.order_amount), 0) DESC) AS row_num,
RANK() OVER (ORDER BY COALESCE(SUM(o.order_amount), 0) DESC) AS rank_val, DENSE_RANK() OVER (ORDER BY COALESCE(SUM(o.order_amount), 0) DESC) 
AS dense_rank_val FROM customers c LEFT JOIN orders o ON c.cust_id = o.customer_id GROUP BY c.cust_id, c.cust_name;

--  Top 3 products per category (CTE + DENSE_RANK)
WITH product_sales AS (SELECT p.category, p.product_id, p.product_name, COALESCE(SUM(o.order_amount), 0) AS total_sales, DENSE_RANK() OVER 
(PARTITION BY p.category ORDER BY COALESCE(SUM(o.order_amount), 0) DESC) AS cat_rank FROM products p LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category, p.product_id, p.product_name) SELECT category, product_id, product_name, total_sales, cat_rank FROM product_sales
WHERE cat_rank <= 3 ORDER BY category, cat_rank;

-- Top 3 products per category using ROW_NUMBER (strictly 3 rows per category)
WITH ranked_products AS (SELECT p.category, p.product_name, COALESCE(SUM(o.order_amount), 0) AS revenue, ROW_NUMBER() OVER (PARTITION BY p.category
ORDER BY COALESCE(SUM(o.order_amount), 0) DESC, p.product_id ASC) AS rn FROM products p LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category, p.product_id, p.product_name) SELECT category, product_name, revenue, rn FROM ranked_products WHERE rn <= 3;

--  Employee salary ranking overall and within department
SELECT emp_id, emp_name, department, salary, RANK() OVER (ORDER BY salary DESC) AS overall_rank, DENSE_RANK() OVER (ORDER BY salary DESC) AS overall_dense_rank,
DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dept_salary_rank FROM employees;

--  Highest-paid employee(s) per department using CTE & DENSE_RANK
WITH dept_ranked_emp AS (SELECT emp_name, department, salary, DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk FROM employees)
SELECT emp_name, department, salary FROM dept_ranked_emp WHERE rnk = 1;

-- [Task #4] Monthly revenue
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, COUNT(order_id) AS total_orders, SUM(order_amount) AS monthly_revenue FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m') ORDER BY order_month;

--  Previous month's revenue using LAG()
WITH monthly_rev AS (SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, SUM(order_amount) AS current_revenue FROM orders 
GROUP BY DATE_FORMAT(order_date, '%Y-%m')) SELECT order_month, current_revenue, LAG(current_revenue, 1) OVER (ORDER BY order_month) 
AS prev_month_revenue FROM monthly_rev;

--  Next month's revenue preview using LEAD()
WITH monthly_rev AS (SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, SUM(order_amount) AS current_revenue FROM orders GROUP BY
DATE_FORMAT(order_date, '%Y-%m')) SELECT order_month, current_revenue, LEAD(current_revenue, 1) OVER (ORDER BY order_month) AS next_month_revenue
FROM monthly_rev;

--  Month-over-Month (MoM) growth amount and % using LAG()
WITH monthly_rev AS (SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, SUM(order_amount) AS current_revenue FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')), mom_calc AS (SELECT order_month, current_revenue, LAG(current_revenue, 1) OVER (ORDER BY order_month)
AS prev_month_revenue FROM monthly_rev) SELECT order_month, current_revenue, prev_month_revenue, (current_revenue - prev_month_revenue) AS mom_diff,
ROUND(((current_revenue - prev_month_revenue) / NULLIF(prev_month_revenue, 0)) * 100, 2) AS mom_growth_pct FROM mom_calc;

--  Running cumulative revenue over time
SELECT order_id, order_date, order_amount, SUM(order_amount) OVER (ORDER BY order_date, order_id) AS running_total_revenue FROM orders;

-- compare each other amount with customer's previous order using LAG()
SELECT cust_id, order_id, order_date, order_amount, LAG(order_amount) OVER (PARTITION BY cust_id ORDER BY order_date, order_id) AS prev_order_amount, 
order_amount - LAG(order_amount) OVER (PARTITION BY cust_id ORDER BY order_date, order_id) AS diff_from_prev_order FROM orders;

-- Customer's share (%) of total revenue using window SUM()
SELECT c.cust_id, c.cust_name, COALESCE(SUM(o.order_amount), 0) AS cust_revenue, ROUND((COALESCE(SUM(o.order_amount), 0) * 100.0) / NULLIF(SUM(COALESCE(SUM(o.order_amount),
0)) OVER (), 0), 2) AS revenue_share_pct FROM customers c LEFT JOIN orders o ON c.cust_id = o.cust_id GROUP BY c.cust_id, c.cust_name ORDER BY
cust_revenue DESC;


