{{ config(
    materialized='table'
) }}

WITH sales AS (

    SELECT *
    FROM {{ ref('bronze_sales') }}

),

customer AS (

    SELECT *
    FROM {{ ref('bronze_customer') }}

),

product AS (

    SELECT *
    FROM {{ ref('bronze_product') }}

)

SELECT

    -- Sales Info
    s.sales_id,
    s.date_sk,
    s.store_sk,
    s.customer_sk,
    s.product_sk,
    s.promotion_sk,

    -- Customer Info
    c.customer_code,
    c.first_name,
    c.last_name,
    c.gender,
    c.email,
    c.phone,
    c.loyalty_tier,
    c.signup_date,

    -- Product Info
    p.product_code,
    p.product_name,
    p.department,
    p.category,
    p.supplier_sk,
    p.uom,

    -- Measures
    s.quantity,
    s.unit_price,
    s.gross_amount,
    s.discount_amount,
    s.net_amount,
    s.payment_method,

    -- Derived Columns
    (s.quantity * s.unit_price) AS calculated_gross_amount,

    CASE
        WHEN s.gross_amount = 0 THEN 0
        ELSE ROUND(
            (s.discount_amount / s.gross_amount) * 100,
            2
        )
    END AS discount_percentage,

    CURRENT_TIMESTAMP AS silver_load_timestamp

FROM sales s

LEFT JOIN customer c
    ON s.customer_sk = c.customer_sk

LEFT JOIN product p
    ON s.product_sk = p.product_sk