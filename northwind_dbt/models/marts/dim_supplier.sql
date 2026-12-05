SELECT
    supplier_id AS supplier_key,
    supplier_name,
    country
FROM {{ ref('stg_suppliers') }}
