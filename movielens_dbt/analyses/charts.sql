






SELECT rating_month::DATE, rating_count
FROM dbt_reporting.rpt_ratings_by_month
ORDER BY rating_month;


SELECT title, avg_rating, rating_count
FROM dbt_reporting.rpt_movie_ratings
WHERE rating_count >= 100
ORDER BY avg_rating DESC, rating_count DESC
LIMIT 10;

SELECT age_group, avg_rating, rating_count
FROM dbt_reporting.rpt_ratings_by_age_group
ORDER BY (age_group <> 'Under 18'), age_group;













