-- Retail Sales & Customer Analytics
-- Run after 01_schema.sql and 02_sample_data.sql.
USE retail_sales_analytics;

-- 1. Revenue by order (JOIN + GROUP BY)
SELECT o.order_id, o.order_date,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       SUM(oi.quantity * oi.unit_price) AS order_value
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY o.order_id, o.order_date, customer_name
ORDER BY order_value DESC;

-- 2. Category performance (aggregate functions)
SELECT p.category,
       SUM(oi.quantity) AS units_sold,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS gross_sales
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped','Delivered')
GROUP BY p.category
ORDER BY gross_sales DESC;

-- 3. Customers whose spend is above the average customer spend (subquery)
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       SUM(oi.quantity * oi.unit_price) AS total_spend
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, customer_name
HAVING total_spend > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(oi2.quantity * oi2.unit_price) AS customer_total
        FROM orders o2
        JOIN order_items oi2 ON oi2.order_id = o2.order_id
        WHERE o2.order_status = 'Delivered'
        GROUP BY o2.customer_id
    ) AS customer_spending
)
ORDER BY total_spend DESC;

-- 4. Monthly revenue (date functions)
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 5. Rank customers by revenue (CTE + window function)
WITH customer_revenue AS (
    SELECT c.customer_id,
           CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, customer_name
)
SELECT customer_id, customer_name, revenue,
       DENSE_RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM customer_revenue;

-- 6. Products never ordered (LEFT JOIN + NULL)
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
WHERE oi.product_id IS NULL;

-- 7. Payment method analysis
SELECT payment_method, payment_status,
       COUNT(*) AS transaction_count,
       SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method, payment_status
ORDER BY payment_method, payment_status;

-- 8. Repeat customers (HAVING)
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(DISTINCT o.order_id) AS delivered_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, customer_name
HAVING COUNT(DISTINCT o.order_id) >= 2;

-- 9. Order value bands (CASE)
SELECT order_id,
       SUM(quantity * unit_price) AS order_value,
       CASE
           WHEN SUM(quantity * unit_price) >= 4000 THEN 'High'
           WHEN SUM(quantity * unit_price) >= 2000 THEN 'Medium'
           ELSE 'Low'
       END AS value_segment
FROM order_items
GROUP BY order_id
ORDER BY order_value DESC;

-- 10. Running monthly revenue (CTE + window function)
WITH monthly_sales AS (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT sales_month, revenue,
       SUM(revenue) OVER (ORDER BY sales_month) AS cumulative_revenue
FROM monthly_sales
ORDER BY sales_month;
