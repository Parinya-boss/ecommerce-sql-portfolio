-- IT-002: Find nonpositive quantities or negative unit prices; zero prices are allowed in this lab.
USE ecommerce_sql_lab;

SELECT item_id, order_id, product_id, quantity, unit_price
FROM order_items
WHERE quantity <= 0 OR unit_price < 0
ORDER BY item_id;
