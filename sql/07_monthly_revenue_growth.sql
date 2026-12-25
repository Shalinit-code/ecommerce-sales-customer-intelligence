WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
        ROUND(SUM(oi.price), 2) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
),

revenue_comparison AS (
    SELECT
        sales_month,
        revenue,
        LAG(revenue) OVER (ORDER BY sales_month) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    sales_month,
    revenue,
    previous_month_revenue,
    ROUND(
        ((revenue - previous_month_revenue) /
        NULLIF(previous_month_revenue, 0)) * 100, 2
    ) AS growth_percentage
FROM revenue_comparison
ORDER BY sales_month;