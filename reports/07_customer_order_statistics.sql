USE ecommerce_self_lab;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(dt.order_id) AS total_order,
    ROUND(AVG(order_total), 2) AS Average_order_amount,
    MAX(order_total) AS Max_order_amount,
    MIN(order_total) AS Min_order_amount
FROM(
    SELECT 
        o.order_id,
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, o.customer_id
) AS dt
JOIN customers AS c ON c.customer_id = dt.customer_id
GROUP BY c.customer_id
ORDER BY Max_order_amount DESC , c.customer_id ASC