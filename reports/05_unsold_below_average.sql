-- Unsold products priced below the average current price of all products.
USE ecommerce_sql_lab;

SELECT p.product_id, p.product_name, p.category, p.price
FROM products AS p
WHERE NOT EXISTS (
    SELECT 1 FROM order_items AS oi WHERE oi.product_id = p.product_id
)
AND p.price < (SELECT AVG(price) FROM products)
ORDER BY p.price ASC, p.product_id ASC;
