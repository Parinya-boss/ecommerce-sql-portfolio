USE ecommerce_self_lab;

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products AS p
WHERE NOT EXISTS (SELECT oi.product_id FROM order_items AS oi WHERE oi.product_id = p.product_id)
HAVING p.price < (SELECT AVG(price) FROM products)
ORDER BY p.price ASC, p.product_id ASC