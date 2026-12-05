SELECT
    DATE_TRUNC('month', d.date)::DATE AS rating_month,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY 1
