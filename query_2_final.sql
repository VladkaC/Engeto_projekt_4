SELECT 
	category, 
	payroll_year AS year,
	round(value_payroll/value_price::numeric) AS units_affordable
FROM t_vladena_ceplechova_project_sql_primary_final  
WHERE category IN ('Chléb konzumní kmínový', 'Mléko polotučné pasterované')
AND industry_branch IS NULL 
AND payroll_year IN (2006, 2018)
GROUP BY  payroll_year, value_payroll, category, value_price
ORDER BY category ; 
