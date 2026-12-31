# Data-Internship
# Data Internship Portfolio (`Days 1–14`)

A hands-on 14-day Data Analytics portfolio covering Python programming, exploratory data analysis, SQL querying, statistics & probability, and Power BI dashboarding with DAX.

## Tools & Technologies
- **Programming & Data Analysis:** Python, NumPy, Pandas, Google Colab
- **Data Visualization:** Matplotlib, Seaborn
- **Database:** SQL
- **Business Intelligence:** Power BI Desktop, DAX

## Portfolio Highlights (Days 1–14)
- **Python & Data Handling:** Core Python scripts, NumPy, and Pandas basics (`Day01_DA python codes.py`, `day_3_python-work.py`, `Day_02_Task.py`, `Day04_NumPy.ipynb`, `Day05_Pandas_Basics.ipynb`)
- **SQL:** Querying and analytical SQL scripts (`day07_queries.sql`, `Day08_Advanced_queries.sql`)
- **Statistics & Probability:** Statistical analysis and probability notebooks (`Day09_Statistics.ipynb`, `Copy of Day10_Probability.ipynb`)
- **Data Visualization:** Matplotlib and Seaborn charts (`Copy of Day11_Matplotlib_visualization.ipynb`, `Day12_Seaborn.ipynb`)
- **Power BI & DAX:** Sales dashboard and DAX measures (`Database_day13.pbix`, `Day14_PowerBI_DAX_Dashboard.pbix`)
-
## Portfolio Highlights (Days 17–19)##:
- ** ML algorithms (Day17_ML_Algorithms.ipynb), model evaluation & comparison (Day18_Model_Evaluation.ipynb),
- **  ani preprocessing/tuning pipeline (Day19_Feature_Engineering_Pipeline.ipynb).

## Day 20 Foundation Mini-Project section ## :
- ** Dataset (day20_sales_data.csv), notebook (Day20_Foundation_Mini-Project.ipynb,
- ** Linear Regression R² ~0.873), SQL queries (day20_analysis.sql),
- ** Power BI dashboard (Day20_Mini_Project_Dashboard.pbix), ani key findings (Books top revenue category).



## Retail Sales Customer Analysis ## 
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
-
# Day 06: SQL Database Setup & Core Queries

## Objective
Set up `retail_analytics_db` in MySQL Workbench, load the cleaned 8,000-record retail dataset into `retail_sales`, and verify core KPI parity against the Day 05 Python summary.

## Deliverables
- `SQL/Database_Creation.sql` — Database, `retail_sales` table, primary key, and indexes
- `SQL/Day06_Core_Queries.sql` — Row-count, uniqueness, date-range, KPI, category, loss-order, and null checks
- `Reports/Day06_SQL_Setup_Notes.md` — Setup and validation notes

## Schema & Import Notes
- **Primary Key:** `OrderID`
- **Indexes:** `OrderDate`, `ProductCategory`, `Region`, `CustomerID`
- **Import Method:** Table Data Import Wizard using `Cleaned_Retail_Data.csv` with `Truncate table before import`
- **Cleanup:** Removed stray trailing `retail_sales` line after table creation before running queries

## Validation Checklist
- [ ] `total_rows` = 8,000 and `unique_orders` = 8,000
- [ ] `null_order_id`, `null_order_date`, and `null_sales` = 0
- [ ] `total_sales`, `total_profit`, `profit_margin_pct`, `aov`, `return_rate_pct`, and `avg_rating` match Day 05 KPIs


# Day 08: Customer & Regional Performance Analysis

## Objective
Evaluate regional revenue shares, top-performing cities, customer segments, high-value customers, and channel/payment profitability in `retail_analytics_db.retail_sales`.

## Deliverables
- `SQL/Day08_Customer_Regional_Queries.sql`
- `Reports/Day08_Customer_Regional_Summary.md`

## Key Findings
- **Top Region:** Add Rank 1 region, sales share %, and margin %
- **Leading Cities:** Add top city per region from Query 2
- **Best Segment:** Add highest `revenue_per_customer` and margin % segment
- **Watchouts:** Highlight any region/channel with high `return_rate_pct` or `loss_orders`

# Day 09: Returns, Delivery & Margin Bleed Analysis

## Objective
Identify root causes behind returns, shipping/delivery friction, and negative-profit orders in `retail_analytics_db.retail_sales`.

## Deliverables
- `SQL/Day09_Returns_Margin_DeepDive.sql`
- `Reports/Day09_Returns_Margin_Summary.md`

## Key Findings
- **Highest Return Category:** Add category, return_rate_pct, and returned_sales_value
- **Top Return Reason:** Add most frequent ReturnReason
- **Delivery Delay Impact:** Compare 0-2 days vs 6+ days return_rate_pct
- **Biggest Margin Bleed:** Add ProductCategory + discount_tier with largest loss_amount

## High-Risk Loss Orders (Top 5 Sample from Query 5)
- `ORD0003572` (South | Clothing – Mixer | 25% discount): -₹12,887.89 profit (Not returned)
- `ORD0006191` (North | Electronics – Chair | 25% discount): -₹12,311.84 profit (Not returned)
- `ORD0000914` (East | Furniture – Chair | 25% discount): -₹12,075.41 profit (Not returned)
- `ORD0000125` (West | Furniture – Chair | 20% discount): -₹11,144.58 profit (Not returned)
- `ORD0004687` (West | Furniture – Mixer | 25% discount): -₹10,705.39 profit (Not returned)

**Key Takeaway:** The steepest losses are driven by **20–25% discounting** pushing `SalesAmount` below `CostAmount`, even when orders are **not returned**.

# Day 10: SQL Views & Dashboard Data Layer

## Objective
Create reusable, dashboard-ready SQL views in `retail_analytics_db` to power Power BI / Tableau / Excel visuals without duplicating heavy aggregation logic.

## Views Created
- `vw_monthly_kpis`: Monthly revenue, profit, margin %, unique customers, and return rate.
- `vw_category_discount_perf`: Category × discount-tier sales, margin %, and loss-order counts.
- `vw_region_channel_summary`: Region, sales channel, and customer segment KPI breakdown.

## Verification Status
- `vw_monthly_kpis`: Verified (green tick)
- `vw_category_discount_perf`: Verified (green tick)
- `vw_region_channel_summary`: Verified (green tick)
-
