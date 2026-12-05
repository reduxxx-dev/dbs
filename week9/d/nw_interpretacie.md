# Northwind DBT - vizualizacie

## Graf 1 - Trzby podla mesiaca (ciarovy graf)
SQL dotaz:
SELECT TO_CHAR(sales_month, 'YYYY-MM') AS month, total_sales FROM dbt_reporting.rpt_sales_by_month ORDER BY sales_month;

Interpretacia: Mesacne trzby od jula 1996 prevazne rastu a najvyssie su v januari 1997 (cca 83 tisic). Februar 1997 je nizky len preto, ze data konczia uz zaciatkom februara (neuplny mesiac).

## Graf 2 - Trzby podla kategorie (stlpcovy graf)
SQL dotaz:
SELECT category_name, total_sales FROM dbt_reporting.rpt_sales_by_category ORDER BY total_sales DESC;

Interpretacia: Najvacsie trzby prinasa kategoria Beverages (cca 99 tisic), nasleduju Dairy Products a Confections. Najmenej predavaju Produce a Grains/Cereals.

## Graf 3 - Trzby podla zamestnanca (stlpcovy graf)
SQL dotaz:
SELECT employee_name, total_sales FROM dbt_reporting.rpt_sales_by_employee ORDER BY total_sales DESC;

Interpretacia: Margaret Peacock s odstupom vedie (cca 106 tisic), co je viac nez dvojnasobok druheho Nancy Davolio. Ostatni zamestnanci maju trzby v rozmedzi cca 15 az 43 tisic.
