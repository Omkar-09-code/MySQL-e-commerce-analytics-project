# ShopSmart E-Commerce Sales & Customer Analysis (SQL)

An end-to-end relational database design and SQL business intelligence project analyzing sales performance, customer segmentation, product profitability, and payment trends for an online retail store.

## Database Schema
The `shopsmart` database consists of 6 normalized tables connected via primary and foreign keys:
* **`categories`**: Product categories (`Electronics`, `Fashion`, `Home & Kitchen`, `Beauty`, `Sports`)
* **`customer`**: Customer profiles, locations (City/State), and sign-up dates
* **`products`**: Catalog items with retail price and unit cost
* **`orders`**: Order headers tracking customer IDs, dates, and statuses (`Completed`, `Cancelled`, `Returned`)
* **`order_items`**: Line-item transaction details (quantities and unit prices)
* **`payments`**: Transaction records across payment methods (`UPI`, `Card`, `COD`) and statuses

<img width="1225" height="825" alt="image" src="https://github.com/user-attachments/assets/f9119e2b-5a0b-4be4-ac7c-3b3b4fa49855" />

## Key Business Questions Answered
1. **Data Exploration & Filtering:** Customer demographics by city/state, sign-up cohorts, and catalog price tier filtering.
2. **Aggregations & Revenue KPIs:** Total gross vs. completed revenue, category-level revenue contribution, and payment method volume.
3. **Multi-Table Joins:** Customer purchase histories, repeat buyers, unsold inventory detection, and cross-category customer spend.
4. **Customer & Product Segmentation (`CASE WHEN` & Subqueries):**
   * Categorizing products into *Budget*, *Mid-Range*, and *Premium* tiers.
   * Segmenting customers into *Low*, *Medium*, and *High Value* based on completed order spend.
   * Calculating unit profit and profit margin percentages across SKUs.
5. **Time-Series Sales Trends:** Monthly and daily revenue tracking for completed orders in 2025.

## Tools & SQL Concepts Used
* **Database:** MySQL
* **Skills Demonstrated:** DDL/DML (`CREATE`, `INSERT`, Foreign Keys), `INNER` & `LEFT JOIN`, `GROUP BY` & `HAVING`, Subqueries, Conditional Logic (`CASE WHEN`), Date Formatting (`DATE_FORMAT`), and Null Handling (`NULLIF`).

## How to Run
1. Download `shopsmart_analysis.sql`.
2. Execute **Part 1** in MySQL Workbench (or any MySQL-compatible client) to create the `shopsmart` database and populate sample records.
3. Run **Parts 2–6** sequentially to explore the business insights.
