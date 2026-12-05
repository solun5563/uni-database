SELECT
    c.category_name,
    SUM(f.sales_amount) AS total_sales,
    SUM(f.quantity) AS total_quantity
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_product') }} p ON p.product_key = f.product_key
JOIN {{ ref('dim_category') }} c ON c.category_key = p.category_key
GROUP BY c.category_name
