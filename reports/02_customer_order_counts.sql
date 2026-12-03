-- All customers, including customers without orders; one row per customer ID.
USE ecommerce_sql_lab;

SELECT c.customer_id, c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC, c.customer_name ASC, c.customer_id ASC;
