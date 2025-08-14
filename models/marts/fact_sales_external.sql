{{
    config(
        materialized='table',
        tags=['anonymized', 'analytics_safe']
    )
}}

SELECT 
    date_trunc('month', fs.order_date) AS sales_month,
    c.customer_type AS customer_type,
    p.category AS product_category,
    COUNT(*) AS number_of_orders,
    SUM(fs.total_sales_amount) AS total_revenue,
    AVG(fs.total_sales_amount) AS avg_order_value,
    SUM(fs.quantity) AS total_quantity
FROM {{ ref('fact_sales') }} fs
JOIN {{ ref('dim_customers') }} c ON fs.customer_id = c.customer_id
JOIN {{ ref('dim_products') }} p ON fs.product_id = p.product_id
GROUP BY sales_month, customer_type, product_category