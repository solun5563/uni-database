
SELECT rating_month, rating_count
FROM dbt_reporting.rpt_ratings_by_month
ORDER BY rating_month;



SELECT author, rating_count, avg_rating
FROM dbt_reporting.rpt_top_authors
ORDER BY rating_count DESC, author
LIMIT 10;

SELECT release_decade, rating_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_decade
ORDER BY release_decade;


SELECT age_group, avg_rating, rating_count
FROM dbt_reporting.rpt_ratings_by_age_group
ORDER BY age_group;

SELECT education_level, rating_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_education
ORDER BY rating_count DESC;
