WITH dedup_query AS (

SELECT 
    *,
    ROW_NUMBER() OVER (
        PARTITION BY id 
        ORDER BY updated_at DESC
    ) AS dedup

FROM {{ source('source','items') }}

)

SELECT 
    id,
    name,
    category,
    updated_at

FROM dedup_query

WHERE dedup = 1