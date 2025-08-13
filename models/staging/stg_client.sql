{{
    config(
        materialized='view'
    )
}}

with source as (
    select * from {{ source('ecommerce_raw', 'client') }}
),

cleaned as (
    select
        client_id,
        type_id,
        status_id,
        client_name,
        email,
        phone_number,
        address,
        registration_date,
        -- Add data quality: remove any null client_ids
        case 
            when client_id is null then 'INVALID'
            else 'VALID' 
        end as data_quality_flag

    from source
)

select * from cleaned
