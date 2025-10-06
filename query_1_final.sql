SELECT 
    industry_branch,
    COUNT(*) FILTER (WHERE avg_payroll_current < avg_payroll_previous) AS drops
FROM (
    SELECT 
        industry_branch,
        payroll_year,
        value_payroll AS avg_payroll_current,
        LAG(value_payroll) 
        OVER (PARTITION BY industry_branch ORDER BY payroll_year) 
        AS avg_payroll_previous
    FROM t_vladena_ceplechova_project_sql_primary_final  
    GROUP BY industry_branch, payroll_year, value_payroll
) 
WHERE avg_payroll_previous IS NOT NULL
AND industry_branch IS NOT NULL 
GROUP BY industry_branch
ORDER BY drops DESC;