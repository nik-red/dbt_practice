{{ config(
    materialized='table'
) }}

WITH base AS (

    SELECT *
    FROM {{ ref('silver_sales_agg') }}

)

SELECT

    date_sk,
    department,
    category,
    loyalty_tier,
    payment_method,

    COUNT(DISTINCT sales_id) AS total_orders,
    COUNT(DISTINCT customer_sk) AS total_customers,

    SUM(quantity) AS total_quantity_sold,
    SUM(gross_amount) AS total_gross_sales,
    SUM(discount_amount) AS total_discount,
    SUM(net_amount) AS total_net_sales,

    ROUND(AVG(net_amount), 2) AS avg_order_value

FROM base

GROUP BY

    date_sk,
    department,
    category,
    loyalty_tier,
    payment_method