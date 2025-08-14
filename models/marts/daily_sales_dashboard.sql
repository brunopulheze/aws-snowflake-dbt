{{
    config(
        materialized='table',
        tags=['anonymized', 'analytics_safe']
    )
}}

SELECT 
    DATE(fs.order_date) AS sales_day,
    TO_CHAR(order_date, 'DY') AS day_of_week,
    SUM(fs.total_sales_amount) AS total_revenue,
    COUNT(*) AS number_of_orders,
    AVG(fs.total_sales_amount) AS avg_order_value,
    COUNT(DISTINCT fs.customer_id) AS unique_customers_per_day
FROM {{ ref('fact_sales') }} fs
GROUP BY sales_day, day_of_week