-- Optional database objects: run after schema and sample data.
USE retail_sales_analytics;

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       COUNT(DISTINCT o.order_id) AS delivered_orders,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m');

CREATE OR REPLACE VIEW vw_customer_lifetime_value AS
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(DISTINCT o.order_id) AS delivered_orders,
       ROUND(COALESCE(SUM(oi.quantity * oi.unit_price), 0), 2) AS lifetime_value
FROM customers c
LEFT JOIN orders o
    ON o.customer_id = c.customer_id AND o.order_status = 'Delivered'
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, customer_name;

-- Stored procedure: retrieve a customer's delivered order history.
DELIMITER //
CREATE PROCEDURE GetCustomerOrderHistory(IN p_customer_id INT)
BEGIN
    SELECT o.order_id, o.order_date, o.order_status,
           ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_value
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.customer_id = p_customer_id
    GROUP BY o.order_id, o.order_date, o.order_status
    ORDER BY o.order_date DESC;
END //
DELIMITER ;

-- Examples:
-- SELECT * FROM vw_monthly_sales;
-- SELECT * FROM vw_customer_lifetime_value;
-- CALL GetCustomerOrderHistory(1);
