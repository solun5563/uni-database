-- Dotazy k vizualizaciam v dashboard/dashboard.png

-- 1) Pocet hodnoteni po mesiacoch
SELECT rating_month, rating_count
FROM dbt_reporting.rpt_ratings_by_month
ORDER BY rating_month;

-- 2) Top 10 autorov podla poctu hodnoteni
SELECT author, rating_count, avg_rating
FROM dbt_reporting.rpt_top_authors
ORDER BY rating_count DESC, author
LIMIT 10;

-- 3) Hodnotenia podla dekady vydania knihy
SELECT release_decade, rating_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_decade
ORDER BY release_decade;

-- 4) Priemerne hodnotenie podla vekovej skupiny
SELECT age_group, avg_rating, rating_count
FROM dbt_reporting.rpt_ratings_by_age_group
ORDER BY age_group;

-- Doplnkovy prehlad: hodnotenia podla vzdelania
SELECT education_level, rating_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_education
ORDER BY rating_count DESC;
