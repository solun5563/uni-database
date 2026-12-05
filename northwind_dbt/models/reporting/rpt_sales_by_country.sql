SELECT
    c.country,
    SUM(f.sales_amount) AS total_sales,
    SUM(f.quantity) AS total_quantity,
    COUNT(DISTINCT f.customer_key) AS customers
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_customer') }} c ON c.customer_key = f.customer_key
GROUP BY c.country
