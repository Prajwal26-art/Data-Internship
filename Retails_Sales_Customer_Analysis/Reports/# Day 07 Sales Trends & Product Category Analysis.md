# Day 07: Sales Trends & Product Category Analysis

## Objective
Analyze yearly, quarterly, and monthly revenue momentum (including MoM growth) and evaluate product category shares, top SKUs, and discount-tier margin impact using `retail_analytics_db.retail_sales`.

## Deliverables
- `SQL/Day07_Sales_Trends_Queries.sql`
- `Reports/Day07_Sales_Trends_Summary.md`

## Key Takeaways
- **Peak Month / Quarter:** Add exact period and revenue from your SQL result tab
- **Top Category by Sales Share:** Add Rank 1 category and share % from your SQL result tab
- **Margin vs. Discount Insight:**
  - `0% (No Discount)`: 1,352 orders, ₹30,207,945.14 sales, 24.76% margin, 0 loss orders
  - `1–10%`: 2,616 orders, ₹53,908,141.00 sales, 18.41% margin, 169 loss orders
  - `11–20%`: 2,683 orders, ₹51,210,238.75 sales, 8.54% margin, 872 loss orders
  - `20%+`: 1,349 orders, ₹22,666,946.23 sales, -0.24% margin, 670 loss orders

## Margin vs. Discount Insight
- **0% (No Discount):** 1,352 orders, ₹30,207,945.14 sales, 24.76% margin, 0 loss orders.
- **1–10%:** 2,616 orders, ₹53,908,141.00 sales, 18.41% margin, 169 loss orders.
- **11–20%:** 2,683 orders, ₹51,210,238.75 sales, 8.54% margin, 872 loss orders (highest loss-order count).
- **20%+:** 1,349 orders, ₹22,666,946.23 sales, -0.24% margin (overall negative margin), 670 loss orders.
-
