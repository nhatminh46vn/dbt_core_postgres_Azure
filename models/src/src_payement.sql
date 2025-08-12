with raw_payement as ( select * from stripe.payment )

select 
id, 
orderid,
paymentmethod,
status,
amount,
created

from raw_payement

