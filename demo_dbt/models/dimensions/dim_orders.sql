WITH source AS (
    SELECT
        *
    FROM
        {{ ref('raw_orders') }}
)
SELECT
    order_id,
    customer_id,
    status,
    order_date,
    amount
FROM
    source
