# Retail Sales & Customer Analytics (SQL)

An intermediate-level SQL portfolio project built with **MySQL 8.0+**. It models a small online retail business and answers practical questions about revenue, customer behaviour, products, orders and payments.

## Business problem
A retail business wants to understand which products and categories generate sales, who its repeat and high-value customers are, how revenue changes month to month, and how payment methods perform.

## Database schema
- `customers`: customer profile and location
- `products`: product catalogue, category, price and stock
- `orders`: customer orders and order status
- `order_items`: products and quantities within each order
- `payments`: payment amount, method and status

Relationships:
- One customer can place many orders.
- One order can contain many order items.
- One product can appear in many order items.
- Each order has at most one payment record in this sample schema.

## SQL skills demonstrated
- DDL and DML: `CREATE`, `INSERT`, constraints, indexes
- Joins: `INNER JOIN`, `LEFT JOIN`
- Aggregation: `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`
- Subqueries and derived tables
- Common Table Expressions (CTEs)
- Window functions: `DENSE_RANK`, running totals with `SUM() OVER`
- Conditional logic with `CASE`
- Date formatting and grouping
- Views
- Stored procedures
- Data integrity with primary keys, foreign keys, unique and check constraints

## Project structure
```text
Retail_Sales_SQL_Analytics/
├── README.md
└── sql/
    ├── 01_schema.sql
    ├── 02_sample_data.sql
    ├── 03_analysis_queries.sql
    └── 04_views_and_procedure.sql
```

## Requirements
- MySQL Server 8.0 or later
- MySQL Workbench (recommended) or another MySQL client

## Setup and execution
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open and execute `sql/01_schema.sql`.
3. Open and execute `sql/02_sample_data.sql`.
4. Open and execute `sql/03_analysis_queries.sql` to run the analysis.
5. Execute `sql/04_views_and_procedure.sql` to create the views and stored procedure.

Run the procedure example:
```sql
USE retail_sales_analytics;
CALL GetCustomerOrderHistory(1);
```

Query the views:
```sql
SELECT * FROM vw_monthly_sales;
SELECT * FROM vw_customer_lifetime_value;
```

## Example business questions
1. Which categories generate the most revenue?
2. Which customers spend more than the average customer?
3. What is the monthly revenue trend?
4. Which products have never been ordered?
5. Which customers have placed repeat orders?
6. How do payment methods and statuses compare?
7. Who are the highest-revenue customers?

## Notes and limitations
- This is a learning and portfolio project using synthetic sample data; it does not contain real customer information.
- The dataset is deliberately small and is intended to demonstrate SQL querying, not production-scale performance.
- Revenue queries use order-item line totals. Payment totals are analysed separately.
- Cancelled orders are excluded from delivered-sales analysis.
- This project uses MySQL-specific features such as `ENUM`, `DELIMITER`, and `DATE_FORMAT`; it is not intended to run unchanged on PostgreSQL or SQL Server.

## Author
**Atharva Bhatt**

A self-directed SQL project to practise relational database design, intermediate querying and business data analysis.
