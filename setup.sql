-- Convenience script: baseline setup only. Run this OR database/01 and 02, not both.
-- MySQL 8.x / MariaDB-compatible syntax. Use a dedicated practice database.
-- Run once. No existing tables are dropped or overwritten.
CREATE DATABASE IF NOT EXISTS ecommerce_sql_lab
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecommerce_sql_lab;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    recorded_total DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
-- Business-rule checks for stock, quantity, price and duplicate items are
-- intentionally omitted in this lab so controlled anomalies can be inserted.
-- Referential integrity is still enforced by foreign keys.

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
