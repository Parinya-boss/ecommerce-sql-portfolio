USE ecommerce_self_lab;

SELECT
    o.order_id,
    c.customer_name,
    SUM(oi.quantity*oi.unit_price) AS total_value
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id
ORDER BY total_value DESC , o.order_id ASC