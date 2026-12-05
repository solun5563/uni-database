SELECT
    b.release_decade,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b ON b.book_key = f.book_key
WHERE b.release_decade IS NOT NULL
GROUP BY b.release_decade
