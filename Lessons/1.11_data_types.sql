

-- duck
SELECT
    CAST(job_id as VARCHAR) || '-' || CAST(company_id as VARCHAR),
    CAST(job_work_from_home as INT) as job_work_from_home,
    CAST(job_posted_date as DATE) as job_posted_date,
    CAST(salary_year_avg as DECIMAL(10,0)) as salary_year_avg
FROM
    job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;


-- in postgreSQL
SELECT
    job_id::VARCHAR || '-' || company_id::VARCHAR,
    job_work_from_home::INT as job_work_from_home,
    job_posted_date::DATE as job_posted_date,
    salary_year_avg::DECIMAL(10,0) as salary_year_avg
FROM
    job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;





