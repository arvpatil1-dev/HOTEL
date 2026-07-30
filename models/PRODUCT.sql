{{ config(materialized='table') }}

select
    product_id,
    product_name,
    CATEGORY,
    PRICE,
    PRICE*2/100 as discount,
    price*12 as lastprice
from {{ source('raw', 'PRODUCT') }}
