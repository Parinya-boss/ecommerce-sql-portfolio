-- Synthetic baseline; original lesson rows retained and extended.
-- Execute once after 01_create_tables.sql.
USE ecommerce_sql_lab;
START TRANSACTION;
INSERT INTO customers (customer_id, customer_name) VALUES
    (1, 'John'), (2, 'May'), (3, 'Peter'), (4, 'Nina'),
    (5, 'Sam'), (6, 'John');
INSERT INTO products (product_id, product_name, category, price, stock) VALUES
    (1, 'Keyboard', 'Accessories', 800.00, 20),
    (2, 'Mouse', 'Accessories', 350.00, 50),
    (3, 'Monitor', 'Display', 4500.00, 10),
    (4, 'Headphone', 'Multimedia', 1200.00, 15),
    (5, 'USB Cable', 'Accessories', 150.00, 100),
    (6, 'Webcam', 'Multimedia', 1800.00, 8),
    (7, 'Laptop Stand', 'Accessories', 650.00, 12),
    (8, 'Speaker', 'Multimedia', 900.00, 0);
INSERT INTO orders (order_id, customer_id, order_date, recorded_total) VALUES
    (101, 1, '2026-01-10', 1950.00),
    (102, 1, '2026-01-15', 4500.00),
    (103, 2, '2026-01-20', 2500.00),
    (104, 4, '2026-02-01', 1450.00),
    (105, 5, '2026-02-05', 800.00),
    (106, 6, '2026-02-08', 350.00),
    (107, 4, '2026-02-15', 6300.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
    (1, 101, 1, 2, 800.00), (2, 101, 2, 1, 350.00),
    (3, 102, 3, 1, 4500.00), (4, 103, 2, 2, 350.00),
    (5, 103, 6, 1, 1800.00), (6, 104, 7, 1, 650.00),
    (7, 104, 1, 1, 800.00), (8, 105, 1, 1, 800.00),
    (9, 106, 2, 1, 350.00), (10, 107, 3, 1, 4500.00),
    (11, 107, 6, 1, 1800.00);
COMMIT;
