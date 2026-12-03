-- One row per order with line items; historic selling prices rather than current prices.
USE ecommerce_sql_lab;

SELECT o.order_id, c.customer_name,
       SUM(oi.quantity * oi.unit_price) AS total_amount
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.customer_name
ORDER BY total_amount DESC, o.order_id ASC;
