WITH fact_orders AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        amount AS total_amount,
        status
    FROM
        {{ ref('dim_orders') }}
    WHERE
        status = 'completed'
)
SELECT
    order_id,
    customer_id,
    order_date,
    total_amount
FROM
    fact_orders
