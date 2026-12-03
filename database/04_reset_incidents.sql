-- Undo only the known synthetic incident fixtures in this dedicated lab.
-- Do not run after modifying the same IDs for unrelated experiments.
USE ecommerce_sql_lab;
START TRANSACTION;
DELETE FROM order_items WHERE item_id IN (12, 13, 14, 15, 16)
    AND order_id IN (109, 110, 111);
DELETE FROM orders WHERE order_id IN (108, 109, 110, 111);
UPDATE products SET stock = 50 WHERE product_id = 2 AND stock = -3;
COMMIT;
