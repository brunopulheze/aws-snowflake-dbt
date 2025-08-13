{{
    config(
        materialized='view'
    )
}}

with source as (
    select * from {{ source('ecommerce_raw', 'client_type') }}
),

cleaned as (
    select
        type_id,
        type_name,
        -- Add data quality: remove any null client_type_ids
        case 
            when type_id is null then 'INVALID'
            else 'VALID' 
        end as data_quality_flag

    from source
)

select * from cleaned
