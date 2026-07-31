{{ config(materialized='table') }}
select
    ORDER_ID,
    CUSTOMER_ID,
    ORDER_DATE,
    product_id,
     QUANTITY,
    QUANTITY*12 AS sales_amount
from {{ source('raw', 'ORDERS') }}

