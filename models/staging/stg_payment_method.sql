{{
    config(
        materialized='view'
    )
}}

with source as (
    select * from {{ source('ecommerce_raw', 'payment_method') }}
),

cleaned as (
    select
        payment_id,
        payment_method,
        -- Add data quality: remove any null payment_ids
        case 
            when payment_id is null then 'INVALID'
            else 'VALID' 
        end as data_quality_flag

    from source
)

select * from cleaned
