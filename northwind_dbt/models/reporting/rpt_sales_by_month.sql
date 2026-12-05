SELECT
    DATE_TRUNC('month', d.full_date)::DATE AS sales_month,
    SUM(f.sales_amount) AS total_sales,
    SUM(f.quantity) AS total_quantity
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_date') }} d ON d.date_key = f.date_key
GROUP BY DATE_TRUNC('month', d.full_date)
