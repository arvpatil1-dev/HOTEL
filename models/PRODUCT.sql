{{ config(materialized='table') }}

select
    product_id,
    product_name,
    CATEGORY,
    PRICE,
    PRICE*2/100 as discount,
    price*3 as totalfees
from {{ source('raw', 'PRODUCT') }}
