-- Inventory by category; at least two distinct product rows.
USE ecommerce_sql_lab;

SELECT category,
       COUNT(product_id) AS total_products,
       SUM(stock) AS total_stock,
       SUM(price * stock) AS total_inventory_value
FROM products
GROUP BY category
HAVING COUNT(product_id) >= 2
ORDER BY total_inventory_value DESC, category ASC;
