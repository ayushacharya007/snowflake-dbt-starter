WITH source AS (
    SELECT
        *
    FROM
        {{ ref('raw_products') }}
)
SELECT
    product_id,
    product_name,
    category,
    price,
    created_at
FROM
    source
