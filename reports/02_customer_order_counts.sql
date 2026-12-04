USE ecommerce_self_lab;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.customer_id) AS total_order
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_order DESC , c.customer_name ASC , c.customer_id ASC