with raw_orders as ( select * from jaffle_shop.orders )

select 

    id,
    user_id,
    order_date,
    status

from raw_orders
