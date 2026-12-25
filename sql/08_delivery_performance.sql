SELECT
    COUNT(order_id) AS total_delivered_orders,

    ROUND(
        AVG(DATEDIFF(
            order_delivered_customer_date,
            order_purchase_timestamp
        )), 2
    ) AS avg_delivery_days,

    ROUND(
        AVG(DATEDIFF(
            order_estimated_delivery_date,
            order_delivered_customer_date
        )), 2
    ) AS avg_days_early,

    SUM(
        CASE
            WHEN order_delivered_customer_date >
                 order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS late_deliveries

FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;