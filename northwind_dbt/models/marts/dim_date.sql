SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_key,
    d AS full_date,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(month FROM d)::INT AS month,
    EXTRACT(quarter FROM d)::INT AS quarter,
    EXTRACT(year FROM d)::INT AS year
FROM (
    SELECT GENERATE_SERIES(
        (SELECT MIN(order_date) FROM {{ ref('stg_orders') }}),
        (SELECT MAX(order_date) FROM {{ ref('stg_orders') }}),
        INTERVAL '1 day')::DATE AS d
) s
