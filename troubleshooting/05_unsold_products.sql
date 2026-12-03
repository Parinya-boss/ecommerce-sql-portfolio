-- IT-005: Find products without order history (not automatically an incident).
USE ecommerce_sql_lab;

SELECT p.product_id, p.product_name, p.category, p.stock
FROM products AS p
WHERE NOT EXISTS (
    SELECT 1 FROM order_items AS oi WHERE oi.product_id = p.product_id
)
ORDER BY p.product_id;
