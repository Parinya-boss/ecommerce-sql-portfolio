-- Products priced above their own category average.
USE ecommerce_sql_lab;

SELECT p.product_id, p.product_name, p.category, p.price
FROM products AS p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products AS p2
    WHERE p2.category = p.category
)
ORDER BY p.price DESC, p.product_id ASC;
