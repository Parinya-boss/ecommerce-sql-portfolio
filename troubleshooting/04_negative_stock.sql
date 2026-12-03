-- IT-004: Find products with negative current stock.
USE ecommerce_sql_lab;

SELECT product_id, product_name, stock
FROM products
WHERE stock < 0
ORDER BY stock ASC, product_id ASC;
