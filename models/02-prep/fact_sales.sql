SELECT
    {{ dbt_utils.generate_surrogate_key(['client_id', 'product_id', 'date_id', 'order_id', 'order_product_id']) }} AS sales_id,
    client_id,
    product_id,
    ...
