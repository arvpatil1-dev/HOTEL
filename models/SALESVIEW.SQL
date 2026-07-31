{{ config(materialized='view') }}

select 
order_id,
customer_id,
product_id,
sales_amount
from {{ref('SALES')}}
