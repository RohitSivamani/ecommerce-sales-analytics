# E-commerce Sales & Customer Analytics System (MySQL)

## Project Overview
A relational database management and business analytics project built in **MySQL 8.0+**. The system models an e-commerce platform across 6 interconnected tables and demonstrates end-to-end SQL skills—from schema design and data population to advanced analytics, indexing, views, stored procedures, and transaction handling.

## Database Schema
![ER Diagram](er_diagram.png)

The database (`ecommerce_analytics`) contains 6 normalized tables:
- **customers** – Customer profiles and contact details
- **categories** – Product category taxonomy
- **products** – Product catalog, pricing, and category mapping
- **orders** – Order headers, dates, and fulfillment statuses
- **order_items** – Line-item product quantities and unit prices
- **payments** – Payment transactions, methods, and statuses

## Repository Structure
- `01_create_tables.sql` – Database schema, primary keys, foreign keys, and constraints
- `02_insert_data.sql` – Sample e-commerce dataset
- `03_basic_queries.sql` – Multi-table JOINs, `GROUP BY`, `HAVING`, `LEFT JOIN` anti-joins, `CASE`, and subqueries
- `04_advanced_queries.sql` – CTEs, window functions, revenue comparisons, and customer segmentation
- `05_views_and_procedures.sql` – Performance indexes, reusable views (`vw_monthly_revenue`), stored procedure (`GetCustomerOrders`), and transaction handling (`START TRANSACTION` / `ROLLBACK`)
- `er_diagram.png` – Visual database schema diagram

## Key Business Insights (From Query Output)
- **Top Revenue Category:** Electronics generated the highest revenue (₹164,500.00 across 5 orders / 7 units), followed by Home Appliances (₹86,500.00).
- **Customer Segmentation (`CASE` Tiers):** Classified customers into VIP (> ₹50,000), Regular (₹10,000–₹50,000), and Occasional (< ₹10,000), identifying top spenders including Kiran Rao (₹66,300.00, VIP), Rahul Sharma, and Divya Nair.
- **Monthly Revenue Trend:** Tracked month-over-month revenue performance (2026-01: ₹218,285.00; 2026-02: ₹60,097.00, -72.47% MoM change).

## Tools Used
- **MySQL 8.0 & MySQL Workbench**