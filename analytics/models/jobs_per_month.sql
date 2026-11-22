SELECT 
    DATE_TRUNC('month', search_date) AS month,
    search_term as role,
    COUNT(*) AS postings
FROM {{ref('job_postings')}}
WHERE search_term IS NOT NULL
GROUP BY month, role
ORDER BY month, role