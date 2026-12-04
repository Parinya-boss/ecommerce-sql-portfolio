USE ecommerce_self_lab;

SELECT
    c.customer_id,
    c.customer_name,
    o1.order_id,
    o1.order_date
FROM customers AS c
JOIN orders AS o1 ON c.customer_id = o1.customer_id
WHERE o1.customer_id IN (
    SELECT
        o.customer_id
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    JOIN products AS p ON p.product_id = oi.product_id
    WHERE p.category = 'Display'
    )
ORDER BY o1.order_date DESC , o1.order_id ASC