USE ecommerce_self_lab;

SELECT 
    category,
    COUNT(*) AS total_products, 
    SUM(stock) AS total_stock,
    SUM(price*stock) AS total_inventory_value
FROM products
GROUP BY category
HAVING COUNT(*) >= 2
ORDER BY total_inventory_value DESC;