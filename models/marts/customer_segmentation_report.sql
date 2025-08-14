{{
    config(
        materialized='table',
        tags=['anonymized', 'analytics_safe']
    )
}}


WITH customer_orders AS (
    SELECT
        c.customer_type,
        c.customer_status,
        DATE_TRUNC('quarter', c.registration_date) AS registration_quarter,
        fs.customer_id,
        fs.sales_id,
        fs.order_date,
        fs.total_sales_amount,
        LEAD(fs.order_date) OVER (PARTITION BY fs.customer_id ORDER BY fs.order_date) AS next_order_date
    FROM {{ ref('dim_customers') }} c
    JOIN {{ ref('fact_sales') }} fs ON c.customer_id = fs.customer_id
)
SELECT
    customer_type,
    customer_status,
    registration_quarter,
    AVG(total_sales_amount) AS avg_customer_lifetime_value,
    COUNT(sales_id) / NULLIF(COUNT(DISTINCT customer_id), 0) AS orders_per_customer,
    AVG(DATEDIFF(DAY, order_date, next_order_date)) AS avg_days_between_orders
FROM customer_orders
GROUP BY customer_type, customer_status, registration_quarter
ORDER BY customer_type, customer_status, registration_quarter