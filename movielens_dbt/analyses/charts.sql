-- 1) Počet hodnotení po mesiacoch (Line Chart: X = rating_month, Y = rating_count)
SELECT rating_month::DATE, rating_count
FROM dbt_reporting.rpt_ratings_by_month
ORDER BY rating_month;

-- 2) Top 10 filmov s aspoň 100 hodnoteniami (Bar Chart: X = title, Y = avg_rating)
SELECT title, avg_rating, rating_count
FROM dbt_reporting.rpt_movie_ratings
WHERE rating_count >= 100
ORDER BY avg_rating DESC, rating_count DESC
LIMIT 10;

-- 3) Priemerné hodnotenie podľa vekovej skupiny (Bar Chart: X = age_group, Y = avg_rating)
SELECT age_group, avg_rating, rating_count
FROM dbt_reporting.rpt_ratings_by_age_group
ORDER BY (age_group <> 'Under 18'), age_group;
