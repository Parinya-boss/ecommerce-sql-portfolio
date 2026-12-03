-- IT-003: Detect repeated product rows within the same order; review before treating as a defect.
USE ecommerce_sql_lab;

SELECT order_id, product_id, COUNT(item_id) AS line_count,
       SUM(quantity) AS total_quantity
FROM order_items
GROUP BY order_id, product_id
HAVING COUNT(item_id) > 1
ORDER BY order_id, product_id;
