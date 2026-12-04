USE ecommerce_self_lab;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(*) AS total_orders,
    ROUND(AVG(ot.order_total), 2) AS average_order_amount,
    MAX(ot.order_total) AS max_order_amount,
    MIN(ot.order_total) AS min_order_amount
FROM (
    SELECT
        o.order_id,
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, o.customer_id
) AS ot
JOIN customers AS c ON c.customer_id = ot.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY max_order_amount DESC, c.customer_id ASC;