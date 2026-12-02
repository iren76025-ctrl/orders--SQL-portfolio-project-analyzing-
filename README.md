# Orders & Users SQL Analysis

An end-to-end SQL data analysis project exploring customer orders, registration date anomalies, and key sales metrics.

---

## 📂 Project Structure

```text
orders-sql-analysis/
├── data/
│   ├── orders1.csv                  # Orders dataset
│   └── users.csv                    # Users dataset
├── database/
│   └── kaggle_database              # SQLite database (Kaggle dataset)
├── sql/
│   └── Script_kaggle_database.sql   # SQL script with data cleaning and analysis
└── README.md
```

---

## 🛠️ What Was Done in the SQL Script

### 1. Data Preparation & Cleaning
* **Joining Tables:** Joined the `users` and `orders` tables to analyze customer and order data together.
* **Fixing Registration Date Anomalies:** Identified customers whose registration date (`signup_date`) was recorded later than their first purchase date, and replaced those anomalous dates with the minimum date of the customer's first completed purchase.
* **Date Formatting & Verification:** Formatted dates properly and queried sample records to visually verify data accuracy.

### 2. Metrics Calculation & Business Analysis
* **Unique Customers:** Calculated the total number of active unique buyers.
* **Average Check:** Calculated both average revenue per user and average order value (AOV).
* **Revenue from Completed Orders:** Calculated total revenue generated from successful (`completed`) orders.
* **Orders by City:** Identified the top cities with the highest number of orders.
* **Monthly Order Dynamics:** Analyzed how order volume changes across months.
* **Hourly Sales Dynamics:** Analyzed purchasing activity by hour of the day to identify peak buying hours.
* **Order Status Analysis:** Checked the distribution of orders across different statuses (`completed`, `cancelled`, `returned`, `processing`, `shipped`).
* **First Successful Purchase Date:** Calculated the date of the first completed purchase for each customer.
* **Data Verification for Tableau:** Performed final validation of calculations to prepare data for Tableau dashboards.
