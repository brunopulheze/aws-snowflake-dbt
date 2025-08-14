{{
    config(
        materialized='table',
        tags=['anonymized', 'analytics_safe']
    )
}}

WITH monthly_sales AS (
    SELECT 
        p.category AS product_category,
        DATE_TRUNC('month', fs.order_date) AS month,
        SUM(fs.total_sales_amount) AS total_revenue,
        SUM(fs.quantity) AS total_quantity,
        AVG(fs.price_unit) AS avg_price_unit,
        COUNT(DISTINCT fs.customer_id) AS unique_customers_per_category
    FROM {{ ref('fact_sales') }} fs
    JOIN {{ ref('dim_products') }} p ON fs.product_id = p.product_id
    GROUP BY p.category, DATE_TRUNC('month', fs.order_date)
)
SELECT 
    *,
    LAG(total_revenue, 1) OVER (PARTITION BY product_category ORDER BY month) AS prev_month_revenue,
    total_revenue - LAG(total_revenue, 1) OVER (PARTITION BY product_category ORDER BY month) AS mom_change
FROM monthly_sales
ORDER BY product_category, month