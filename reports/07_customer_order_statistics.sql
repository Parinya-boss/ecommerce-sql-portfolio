-- Count, average, maximum and minimum order value per customer with line items.
USE ecommerce_sql_lab;

SELECT c.customer_id, c.customer_name,
       COUNT(dt.order_id) AS total_orders,
       ROUND(AVG(dt.total_amount), 2) AS average_order_amount,
       MAX(dt.total_amount) AS max_order_amount,
       MIN(dt.total_amount) AS min_order_amount
FROM (
    SELECT o.order_id, o.customer_id,
           SUM(oi.quantity * oi.unit_price) AS total_amount
    FROM orders AS o
    INNER JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, o.customer_id
) AS dt
INNER JOIN customers AS c ON c.customer_id = dt.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY max_order_amount DESC, c.customer_id ASC;
