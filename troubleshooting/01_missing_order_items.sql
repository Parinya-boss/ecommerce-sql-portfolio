-- IT-001: Find orders with no line items. An empty order is a candidate, not proof of a defect.
USE ecommerce_sql_lab;

SELECT o.order_id, o.customer_id, o.order_date, o.recorded_total
FROM orders AS o
WHERE NOT EXISTS (
    SELECT 1 FROM order_items AS oi WHERE oi.order_id = o.order_id
)
ORDER BY o.order_id;
