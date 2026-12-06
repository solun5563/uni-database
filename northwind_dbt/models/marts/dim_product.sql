SELECT
    p.product_id AS product_key,
    p.product_name,
    c.category_key,
    s.supplier_key
FROM {{ ref('stg_products') }} p
JOIN {{ ref('dim_category') }} c ON c.category_key = p.category_id
JOIN {{ ref('dim_supplier') }} s ON s.supplier_key = p.supplier_id
