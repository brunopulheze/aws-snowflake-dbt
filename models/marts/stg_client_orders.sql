-- models/marts/client_orders.sql
{{
    config(
        materialized='table'
    )
}}

with orders as (
    select * from {{ ref('stg_orders') }}
),

client as (
    select * from {{ ref('stg_client') }}
),

joined as (
    select
        c.client_id,
        c.client_name,
        count(o.order_id) as total_orders,
        sum(o.total_amount) as total_spent
    from client c
    left join orders o on c.client_id = o.client_id
    group by c.client_id, c.client_name
)

select * from joined
