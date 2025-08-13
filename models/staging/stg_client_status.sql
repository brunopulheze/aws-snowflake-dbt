{{
    config(
        materialized='view'
    )
}}

with source as (
    select * from {{ source('ecommerce_raw', 'client_status') }}
),

cleaned as (
    select
        status_id,
        status_name,
        -- Add data quality: remove any null client_status_ids
        case 
            when status_id is null then 'INVALID'
            else 'VALID' 
        end as data_quality_flag

    from source
)

select * from cleaned
