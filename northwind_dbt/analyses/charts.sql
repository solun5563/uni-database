
SELECT sales_month, total_sales
FROM dbt_reporting.rpt_sales_by_month
ORDER BY sales_month;


SELECT category_name, total_sales
FROM dbt_reporting.rpt_sales_by_category
ORDER BY total_sales DESC;

SELECT country, total_sales
FROM dbt_reporting.rpt_sales_by_country
ORDER BY total_sales DESC
LIMIT 10;






