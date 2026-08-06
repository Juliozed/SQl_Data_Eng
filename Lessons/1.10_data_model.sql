SELECT 
    *
FROM
    company_dim_test_git
WHERE
    name in ('Facebook', 'Meta');

SELECT
    *
FROM
    information_schema.columns
WHERE table_catalog = 'data_jobs';



sw

DESCRIBE job_postings_fact;
