SELECT
    customer_id AS customer_key,
    customer_name,
    city,
    country
FROM {{ ref('stg_customers') }}
