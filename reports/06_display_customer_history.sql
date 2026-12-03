-- Every order of customers who have ever ordered a Display product, including orders without Display.
USE ecommerce_sql_lab;

SELECT c.customer_id, c.customer_name, o.order_id, o.order_date
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
WHERE c.customer_id IN (
    SELECT o2.customer_id
    FROM orders AS o2
    INNER JOIN order_items AS oi ON oi.order_id = o2.order_id
    INNER JOIN products AS p ON p.product_id = oi.product_id
    WHERE p.category = 'Display'
)
ORDER BY o.order_date DESC, o.order_id ASC;
