WITH job_postings_count AS (
    SELECT 
        company_id,
        COUNT (*) AS total_jobs_count
    FROM 
        job_postings_fact
    GROUP BY 
        company_id
)

SELECT 
       company_dim.name AS company_name,
       job_postings_count.total_jobs_count,
       CASE 
            WHEN job_postings_count.total_jobs_count < 10 THEN 'Small'
            WHEN job_postings_count.total_jobs_count BETWEEN 10 AND 50 THEN 'Medium'
            ELSE 'Large'
       END AS company_size
FROM company_dim
LEFT JOIN job_postings_count 
    ON job_postings_count.company_id = company_dim.company_id
ORDER BY job_postings_count.total_jobs_count DESC





