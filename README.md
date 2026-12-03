# SQL E-Commerce Orders, Customer Behavior & Cohort Analysis

## Project Overview

This project presents an end-to-end SQL analysis of e-commerce customer behavior, sales performance, order statuses, and cohort retention using SQLite. The workflow includes relational database schema design (with primary/foreign keys and indexes), data cleaning and anomaly correction, business KPI calculations, temporal and geographic segmentation, and cohort data preparation for Tableau visualization.

## Live Dashboards & Related Projects

* **Interactive Tableau Dashboard:** [INSERT TABLEAU DASHBOARD LINK]
* **Python Cohort & Retention Analysis:** [INSERT GITHUB LINK TO PYTHON COHORT REPO]
* **Python Order Status & Lost Revenue Analysis:** [INSERT GITHUB LINK TO ORDER STATUS REPO]

## Tools

* **SQL (SQLite)** (schema design, DDL/DML queries, joins, aggregations, date formatting, subqueries)
* **Tableau** (cohort and business KPI visualization)
* **GitHub** for portfolio documentation and version control

## Dataset

The project uses a relational SQLite database (`kaggle_database`) built from two CSV tables (`users.csv` and `orders1.csv`) covering **20,000 orders** from **8,635 active customers**:

| Table / File | Key Columns & Types | Description |
| :--- | :--- | :--- |
| `users` (`users.csv`) | `user_id` (TEXT PK), `name`, `email`, `gender`, `city`, `signup_date` (TEXT `YYYY-MM-DD`) | Customer profile and registration records |
| `orders` (`orders1.csv`) | `order_id` (TEXT PK), `user_id` (TEXT FK), `order_date` (TEXT `YYYY-MM-DD`), `order_status`, `total_amount` (REAL `>= 0`) | Order transactions linked to `users` (`ON UPDATE CASCADE`, `ON DELETE RESTRICT`) |

## Repository Structure

```text
orders--SQL-portfolio-project-analyzing-/
├── README.md
├── data/
│   ├── orders1.csv
│   └── users.csv
├── database/
│   └── kaggle_database
└── sql/
    └── Script_kaggle_database.sql
```

## Analysis Steps

1. Enabled foreign key constraints (`PRAGMA foreign_keys = ON`) and designed normalized `users` and `orders` tables with primary keys, foreign keys, check constraints, and indexes (`idx_orders_user_id`, `idx_orders_order_date`).
2. Standardized date fields (`STRFTIME('%Y-%m-%d', ...)`) and fixed registration anomalies where `signup_date` appeared later than a customer's first completed order (`UPDATE users`).
3. Calculated core business KPIs: total active customers, total order volume, gross revenue, average order value (AOV), and average revenue per user (ARPU).
4. Evaluated completed order revenue and isolated net AOV strictly for `completed` transactions.
5. Analyzed geographic order distribution across cities and monthly sales dynamics (`YYYY-MM`).
6. Identified peak shopping hours (`%H:00`) and evaluated order status distribution (`completed`, `returned`, `cancelled`, etc.).
7. Calculated each customer's first completed purchase date (`MIN`), last completed order date (`MAX`), and aggregated `cohort_month` user counts to prepare clean cohort tables for Tableau.

## Key SQL Topics Used

* **Database Architecture & Indexing:** `CREATE TABLE`, `DROP TABLE IF EXISTS`, `PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `CREATE INDEX`, `PRAGMA foreign_keys = ON`
* **Data Cleaning & Updates:** `UPDATE ... SET`, `WHERE EXISTS`, `STRFTIME()`
* **Joins & Filtering:** `JOIN ... ON`, `WHERE`, `DISTINCT`
* **Aggregations & KPIs:** `COUNT()`, `COUNT(DISTINCT ...)`, `SUM()`, `AVG()`, `MIN()`, `MAX()`, `ROUND()`
* **Grouping & Subqueries:** `GROUP BY`, `ORDER BY ... DESC`, derived tables (`FROM (SELECT ...) t`)

## Key Insights

Based on the analyzed SQLite database:

* **Customer & Order Scale:** The database records **8,635 active customers** and **20,000 total orders**, generating an overall average order value (AOV) of **$596** and an average revenue per customer (ARPU) of **$1,380**.
* **Geographic Concentration:** Order volume is led by **North Michael** and **Johnsonmouth**, with up to **26 orders** per top city.
* **Monthly Sales Seasonality:** Order volume peaked in **March 2024 (950 orders)** and reached its lowest point in **November 2025 (389 orders)**.
* **Peak Purchasing Hours:** Customer activity peaks twice daily—at **11:00 AM** and **6:00 PM (18:00)**.
* **High Return Rate:** Order status breakdown reveals a critically high volume of **returned orders**, nearly matching the count of successfully **completed** orders.

## Recommendations / Next Steps

* **Investigate Product Returns:** Conduct a root-cause audit on returned orders (product quality, sizing/description accuracy, or delivery delays), as return volume rivals completed sales.
* **Optimize Campaign Timing:** Schedule promotional push notifications and email campaigns around peak conversion windows (**11:00 AM** and **6:00 PM**).
* **Address Seasonal Drop-Offs:** Analyze drivers behind the March 2024 peak vs. November 2025 decline to build targeted retention offers during slower months.
* **Visualize Cohort Retention in Tableau:** Connect the prepared `cohort_month` and first-purchase tables to Tableau to track month-over-month cohort retention curves.

## Files

* `sql/Script_kaggle_database.sql` — complete SQL script covering schema creation, data cleaning, KPI queries, and cohort preparation
* `database/kaggle_database` — SQLite database file
* `data/orders1.csv` — raw order transactions dataset
* `data/users.csv` — raw customer profiles dataset
