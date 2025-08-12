{{config(
    materialized='incremental',
    alias='fct_order_payement',
    on_schema_change='fail')
}}


with src_orders as ( select * from {{ ref('src_orders')}} ),

src_payement as ( select * from {{ ref('src_payement')}} ),

order_payement as (
    select 
        o.id as order_id,
        o.user_id,
        o.order_date,
        o.status as order_status,
        p.id as payment_id,
        p.paymentmethod,
        p.status as payment_status,
        p.amount,
        p.created as payment_created
    from src_orders o
    join src_payement p on o.id = p.orderid
)

select *
from order_payement
{% if is_incremental() %}
where payment_created >= (select max(payment_created) from {{ this }})
{% endif %}

