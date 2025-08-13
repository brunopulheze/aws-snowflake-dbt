{{
    config(
        materialized='view'
    )
}}

with source as (
    select * from {{ source('ecommerce_raw', 'order_product') }}
),

cleaned as (
    select
        order_product_id,
        order_id,
        product_id,
        quantity,
        price_unit,
        -- Add data quality: remove any null order_product_ids
        case 
            when order_product_id is null then 'INVALID'
            else 'VALID' 
        end as data_quality_flag

    from source
)

select * from cleaned
