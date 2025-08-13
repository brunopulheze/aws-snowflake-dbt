{{
    config(
        materialized='view'
    )
}}

with source as (
    select * from {{ source('ecommerce_raw', 'product') }}
),

cleaned as (
    select
        product_id,
        product_name,
        category,
        price,
        -- Add data quality: remove any null product_ids
        case 
            when product_id is null then 'INVALID'
            else 'VALID' 
        end as data_quality_flag

    from source
)

select * from cleaned
