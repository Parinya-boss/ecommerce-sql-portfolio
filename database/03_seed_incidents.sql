-- OPTIONAL: controlled bad data. Run only AFTER baseline reports are tested.
-- All data is synthetic; do not use this script against any real database.
USE ecommerce_sql_lab;
START TRANSACTION;
-- IT-001: order without items (108).
-- IT-002: recorded total mismatch (109), and invalid item values (110).
-- IT-003: repeated product within order (111).
INSERT INTO orders (order_id, customer_id, order_date, recorded_total) VALUES
    (108, 2, '2026-03-01', 0.00),
    (109, 5, '2026-03-02', 1000.00),
    (110, 4, '2026-03-03', 0.00),
    (111, 6, '2026-03-04', 700.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
    (12, 109, 1, 1, 800.00),
    (13, 110, 2, 0, 350.00),
    (14, 110, 7, 1, -650.00),
    (15, 111, 2, 1, 350.00),
    (16, 111, 2, 1, 350.00);
-- IT-004: negative stock.
UPDATE products SET stock = -3 WHERE product_id = 2;
COMMIT;
