{{ config(
    indexes=[
        {'columns': ['date_key']},
        {'columns': ['customer_key']},
        {'columns': ['product_key']},
        {'columns': ['employee_key']}
    ]
) }}

SELECT
    od.order_detail_id AS sales_key,
    d.date_key,
    c.customer_key,
    p.product_key,
    e.employee_key,
    od.quantity,
    (od.quantity * sp.price)::DECIMAL(12,2) AS sales_amount
FROM {{ ref('stg_order_details') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('stg_products') }} sp ON sp.product_id = od.product_id
JOIN {{ ref('dim_date') }} d ON d.full_date = o.order_date
JOIN {{ ref('dim_customer') }} c ON c.customer_key = o.customer_id
JOIN {{ ref('dim_product') }} p ON p.product_key = od.product_id
JOIN {{ ref('dim_employee') }} e ON e.employee_key = o.employee_id
