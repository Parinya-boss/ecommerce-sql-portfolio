USE ecommerce_self_lab;

SELECT
    c.customer_id,
    c.customer_name,
    p.category,
    SUM(oi.quantity),
    SUM(oi.quantity*oi.unit_price) AS total_value
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN products AS p ON p.product_id = oi.product_id
GROUP BY p.category, c.customer_id
HAVING total_value >= 1000
ORDER BY total_value DESC , c.customer_id ASC , p.category ASC