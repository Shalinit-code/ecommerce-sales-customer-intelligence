SELECT
    p.product_id,
    p.product_category_name,
    COUNT(oi.order_item_id) AS units_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;