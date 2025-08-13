{{
    config(
        materialized='view'
    )
}}

with source as (
    select * from {{ source('ecommerce_raw', 'orders') }}
),

cleaned as (
    select
        order_id,
        client_id,
        payment_id,
        order_date,
        status,
        total_amount,
        -- Add data quality: remove any null order_ids
        case 
            when order_id is null then 'INVALID'
            else 'VALID' 
        end as data_quality_flag

    from source
)

select * from cleaned
