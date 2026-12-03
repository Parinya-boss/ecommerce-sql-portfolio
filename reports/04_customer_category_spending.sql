-- Customer/category groups with spend at least 1000; sum quantity times historic unit price.
USE ecommerce_sql_lab;

SELECT c.customer_id, c.customer_name, p.category,
       SUM(oi.quantity) AS total_quantity,
       SUM(oi.quantity * oi.unit_price) AS total_amount
FROM customers AS c
INNER JOIN orders AS o ON o.customer_id = c.customer_id
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
INNER JOIN products AS p ON p.product_id = oi.product_id
GROUP BY c.customer_id, c.customer_name, p.category
HAVING SUM(oi.quantity * oi.unit_price) >= 1000
ORDER BY total_amount DESC, c.customer_id ASC, p.category ASC;
