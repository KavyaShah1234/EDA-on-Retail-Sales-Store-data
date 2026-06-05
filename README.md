# EDA-on-Retail-Sales-Store-data
# 🛒 Retail Sales Analytics Project (SQL-Based)

## 📌 Project Overview

This project analyzes retail sales transaction data using **MySQL** to uncover insights related to customer behavior, revenue generation, purchasing patterns, product performance, and sales trends.

The objective of the project is to demonstrate the use of SQL for data cleaning, exploratory data analysis (EDA), customer analytics, and business-oriented reporting.

---

## 🛠️ Tech Stack

- **Database:** MySQL
- **Query Tool:** PopSQL
- **Language:** SQL
- **Data Source:** Retail Sales Dataset (CSV)
- **Version Control:** Git & GitHub

---

## 📂 Dataset Description

The dataset contains transactional retail sales data with information such as:

- `transactions_id` → Unique transaction identifier
- `sale_date` → Date of purchase
- `sale_time` → Time of purchase
- `customer_id` → Customer identifier
- `gender` → Customer gender
- `age` → Customer age
- `category` → Product category
- `quantity` → Quantity purchased
- `price_per_unit` → Unit selling price
- `cogs` → Cost of goods sold
- `total_sale` → Revenue generated from the transaction

---

## 🧠 SQL Concepts Used

### Data Cleaning
- Identification of missing values
- Removal of incomplete records
- Data validation checks

### Aggregations
- `SUM()`
- `AVG()`
- `COUNT()`
- `COUNT(DISTINCT)`

### Grouping & Filtering
- `GROUP BY`
- `HAVING`
- `ORDER BY`

### Common Table Expressions (CTEs)
Used to break complex analytical problems into smaller logical steps.

### Window Functions
- `LAG()`
- Running totals
- Cumulative percentage calculations

### Date Functions
- `YEAR()`
- `MONTH()`
- `DAY()`
- `DAYNAME()`
- `DATEDIFF()`

### Statistical Analysis
- `STDDEV()` for spending volatility analysis

---

## 📊 Business Questions Answered

### Sales Performance
1. How have total sales changed over time?
2. Which product categories generate the highest revenue?
3. Which days of the week generate the most sales?
4. What are the seasonal revenue patterns?

### Customer Analytics
5. Who are the top customers by spending?
6. Which customers shop most frequently?
7. What is the average revenue generated per customer?
8. What is the average time gap between customer purchases?
9. Which customers contribute the largest share of revenue?

### Revenue Analysis
10. What percentage of revenue comes from high-value customers?
11. What percentage of customers contribute to 80% of revenue (Pareto Analysis)?
12. How is revenue distributed across customer segments?

### Behavioral Insights
13. Which customers exhibit the highest spending volatility?
14. Are there unusual spikes or drops in daily sales?
15. Which customers have low purchase frequency and may require retention efforts?

---

## 🔍 Key Analysis Techniques

### Customer Revenue Contribution
Calculated the revenue contribution of individual customers and identified the highest-value customer segments.

### Pareto (80/20) Analysis
Determined the percentage of customers responsible for generating approximately 80% of total revenue.

### Spending Volatility Analysis
Used standard deviation to identify customers with highly variable spending patterns.

### Customer Purchase Gap Analysis
Measured the average number of days between purchases using window functions and date calculations.

### Revenue Segmentation
Segmented customers based on transaction frequency and evaluated their contribution to total revenue.

---

## 📈 Example Insights Generated

- Identified the highest revenue-generating product categories.
- Measured customer concentration of revenue.
- Detected seasonal patterns in purchasing behavior.
- Evaluated customer spending consistency using volatility metrics.
- Analyzed customer retention opportunities through purchase frequency analysis.
- Quantified the revenue impact of top customer segments.

---

## 🚀 Skills Demonstrated

- SQL Query Writing
- Data Cleaning
- Exploratory Data Analysis (EDA)
- Business Analytics
- Customer Segmentation
- Revenue Analysis
- Window Functions
- Statistical Analysis
- Data Storytelling

---

## 📁 Repository Contents

- `retail_sales_analysis.sql` → Complete SQL analysis script
- `README.md` → Project documentation
- Future Updates:
  - Power BI Dashboard
  - Visual Analytics Report
  - Executive Summary

---

## 📬 Author

**Kavya Shah**

Aspiring Data & Business Analyst with interests in analytics, business intelligence, and data-driven decision making.
