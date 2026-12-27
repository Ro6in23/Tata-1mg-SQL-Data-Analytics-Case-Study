# Tata-1mg-SQL-Data-Analytics-Case-Study
End-to-end SQL data analytics case study on Tata 1mg e-pharmacy orders, delivery SLAs, city-level demand, and YoY regional category growth. Includes MySQL queries, verified outputs, a PDF case study report, and a presentation deck.

# Tata 1mg – SQL Data Analytics Case Study

![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Domain](https://img.shields.io/badge/Domain-E--Pharmacy-008080?style=flat-square)
![Deliverables](https://img.shields.io/badge/Deliverables-PDF%20%7C%20Slides%20%7C%20SQL-0A2540?style=flat-square)

An end-to-end **SQL Data Analytics Case Study** analyzing order performance, geographic demand, express delivery SLAs, and seasonal year-over-year (YoY) category growth for **Tata 1mg**. Built to demonstrate practical SQL problem-solving, query optimization, and executive-ready business storytelling.

---

## Project Overview

In the competitive e-pharmacy industry, operational efficiency and regional demand forecasting directly impact customer retention and revenue. This project uses **MySQL** to answer four core business questions across five relational tables (`cities`, `customers`, `orders`, `order_items`, and `products`), translating raw transactional data into actionable business insights.

---

## Business Questions Answered

1. **Monthly Performance Snapshot (October 2026)**
   - *Question:* What are the total orders, delivered orders, realized revenue, and average order value (AOV)?
   - *Key Result:* **1,800** total orders | **1,658** delivered (92.11%) | **₹18,97,452.05** revenue | **₹1,144.42** AOV.

2. **Geographic Demand Concentration**
   - *Question:* Which are the top 10 cities by total orders, and what is each city’s percentage share of all orders?
   - *Key Result:* **Delhi** leads with **5,022 orders (16.74%)**, followed by **Bengaluru (15.00%)** and **Mumbai (13.10%)**. Together, the top 3 cities drive **44.84%** of total order volume.

3. **Express Delivery SLA Performance**
   - *Question:* For each express city, what percentage of express orders are delivered after 60 minutes?
   - *Key Result:* **Pune** is a major operational outlier with **28.22%** of express orders breaching the 60-minute SLA, compared to **6.11%–8.13%** across the other nine express cities.

4. **Year-over-Year (YoY) Seasonal Category Growth**
   - *Question:* How do *Fever & Cold* sales in Sep–Oct 2026 compare with Sep–Oct 2025 by region, including YoY growth %?
   - *Key Result:* **North** region doubled its sales with **+101.91% YoY growth** (₹37,465.87 → ₹75,648.30), followed by Central (+59.14%) and West (+45.05%).

---

## Key Insights & Recommendations

- **Address Pune’s Express Delivery Bottleneck:** Audit dark-store inventory, rider capacity, and routing in Pune to bring the 28.22% late-delivery rate down toward the 6–8% network benchmark.
- **Scale Pre-Season Inventory in North India:** With *Fever & Cold* demand growing +101.91% YoY in the North, proactively increase safety stock ahead of the September–October seasonal surge.
- **Protect High-Volume Core Markets:** Delhi, Bengaluru, and Mumbai account for nearly half of all orders—prioritize fulfillment reliability and retention campaigns in these Tier-1 hubs.

---

## SQL Concepts & Techniques Used

- **Multi-table `JOIN`s** (`INNER JOIN` with `ON` and `USING`) across relational schemas
- **Common Table Expressions (CTEs)** (`WITH`) for readable, modular transformations
- **Conditional Aggregation** (`SUM(CASE WHEN ... END)` and `AVG(CASE WHEN ... END)`)
- **Scalar Subqueries** for calculating global percentage shares
- **Date & Time Functions** (`TIMESTAMPDIFF`, `YEAR()`, `MONTH()`, sargable date ranges)
- **Formatting & Arithmetic** (`ROUND()`, `CONCAT()`, YoY growth formulas)
- **Query Optimization:** Consolidated four separate single-metric scans into one single-pass query for October 2026 KPIs.

---

## Repository Structure

```text
├── Tata_1mg_project.sql                       # Complete MySQL script with all queries
├── Tata_1mg_SQL_Analytics_Case_Study.pdf      # Detailed corporate PDF case study report
├── Tata_1mg_SQL_Analytics_Presentation.pdf    # 14-slide executive presentation deck
├── outputs/                                   # Exported CSV query results
│   ├── last month_glance_1mg.csv
│   ├── %share_cities_1mg.csv
│   ├── express_order%_1mg.csv
│   ├── yoy_1mg.csv
│   ├── total_orders_1mg.csv
│   ├── delivered_orders_1mg.csv
│   ├── revenue_1mg.csv
│   └── AOV_1mg.csv
└── README.md
