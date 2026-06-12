SELECT 
    comp.name
FROM
    job_postings_fact AS jpf
LEFT JOIN company_dim AS comp
    ON jpf.company_id = comp.company_id
WHERE 
    (jpf.job_health_insurance = '1') AND
    (EXTRACT (MONTH FROM job_posted_date) IN (4,5,6) AND 
    EXTRACT (YEAR FROM job_posted_date) = 2023);