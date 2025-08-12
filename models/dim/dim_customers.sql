WITH src_customers AS (
    SELECT *
    FROM {{ ref('src_customers') }}
)

SELECT * 
FROM src_customers