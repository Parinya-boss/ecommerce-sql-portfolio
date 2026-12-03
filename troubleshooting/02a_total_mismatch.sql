-- IT-002: Compare recorded subtotal with sum of historic line amounts; excludes empty orders.
USE ecommerce_sql_lab;

SELECT o.order_id, o.recorded_total,
       SUM(oi.quantity * oi.unit_price) AS calculated_total,
       o.recorded_total - SUM(oi.quantity * oi.unit_price) AS difference
FROM orders AS o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.recorded_total
HAVING o.recorded_total <> SUM(oi.quantity * oi.unit_price)
ORDER BY o.order_id;
