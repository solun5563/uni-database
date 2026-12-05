-- Graf 1: Tržby po mesiacoch (Line Chart: X = sales_month, Y = total_sales)
-- Od októbra 1996 tržby výrazne rástli, vrchol je v januári 1997 (83 400).
-- Pokles vo februári 1997 spôsobuje to, že dáta končia 12. februára.
SELECT sales_month, total_sales
FROM dbt_reporting.rpt_sales_by_month
ORDER BY sales_month;

-- Graf 2: Tržby podľa kategórie (Bar Chart: X = category_name, Y = total_sales)
-- Najvyššie tržby má kategória Beverages (99 465), približne štvrtina zo všetkých.
-- Nasleduje Dairy Products (69 921), najmenej má Grains/Cereals (22 328).
SELECT category_name, total_sales
FROM dbt_reporting.rpt_sales_by_category
ORDER BY total_sales DESC;

-- Graf 3: Top 10 krajín podľa tržieb (Bar Chart: X = country, Y = total_sales)
-- Najviac nakupujú zákazníci z USA (69 612), potom z Rakúska (51 672) a Nemecka (47 242).
-- Tieto tri krajiny tvoria asi 44 % všetkých tržieb.
SELECT country, total_sales
FROM dbt_reporting.rpt_sales_by_country
ORDER BY total_sales DESC
LIMIT 10;
