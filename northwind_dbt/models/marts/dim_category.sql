SELECT
    category_id AS category_key,
    category_name
FROM {{ ref('stg_categories') }}
