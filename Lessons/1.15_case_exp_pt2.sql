-- bucket salaries
-- < 25 = 'Low'
-- 25 - 30 = 'Medium'
-- + 50 = 'High'


SELECT
    job_title_short,
    salary_hour_avg,
    CASE
        WHEN salary_hour_avg < 25 THEN 'Low'
        WHEN salary_hour_avg < 50 THEN 'Medium'
        ELSE 'High'
        END AS salary_category
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL
LIMIT 10;

-- Handling Missing data
-- Filter NULL salary values


SELECT
    job_title_short,
    salary_hour_avg,
    CASE
        WHEN salary_hour_avg IS NULL THEN 'Missing'
        WHEN salary_hour_avg < 25 THEN 'Low'
        WHEN salary_hour_avg < 50 THEN 'Medium'
        ELSE 'High'
        END AS salary_category
FROM
    job_postings_fact
LIMIT 10;

-- Categorizing Categorical Values
-- Classify the 'job_title' column values as :
    -- 'Data Analyst'
    -- 'Data Engineer'
    -- 'Data Scientist'

SELECT
    job_title,
    job_title_short,
    CASE
        WHEN job_title LIKE '%Data%' AND job_title LIKE '%Analyst%' THEN 'Data Analyst'
        WHEN job_title LIKE '%Data%' AND job_title LIKE '%Engineer%' THEN 'Data Engineer'
        WHEN job_title LIKE '%Data%' AND job_title LIKE '%Scientist%' THEN 'Data Scientist'
        ELSE 'N/A'
        END AS job_title_cat,
FROM
    job_postings_fact
ORDER BY RANDOM()
LIMIT 20;
-- for lower case situations, we'll do different texts later on... 

-- Conditional Aggregation
-- Calculate Median Salaries to different Buckets
    -- < $100K
    -- >= $100k
SELECT
    job_title_short,
    COUNT(*) as total_postings,
    MEDIAN(
        CASE 
            WHEN salary_year_avg < 100_000 THEN salary_year_avg
        END
    ) AS Median_low_salary,
    MEDIAN ( 
        CASE 
            WHEN salary_year_avg >= 100_000 THEN salary_year_avg
        END 
    ) AS median_high_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
GROUP BY
    job_title_short;

-- Final Example : Conditional Calculations
-- Compute a standardized_salary using yearly salary and adjusted hourly salary (e.g 2028 hours/year)
-- categorize salaries in tiers of:
    -- < 75k low
    -- 75k to 150k Medium
    -- >= 150k High

WITH salaries AS (

    SELECT
        job_title_short,
        salary_hour_avg,
        salary_year_avg,
        CASE
            WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
            WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg* 2080
        END AS standardized_salary
    FROM
        job_postings_fact
    WHERE 
        salary_year_avg IS NOT NULL OR salary_hour_avg IS NOT NULL
)
SELECT
    *,
    CASE
        WHEN standardized_salary IS NULL THEN 'Missing'
        WHEN standardized_salary < 75_000 THEN 'Low'
        WHEN standardized_salary < 150_000 THEN 'Medium'
        ELSE 'High'
    END as salary_bucket
FROM salaries
ORDER BY standardized_salary 
LIMIT 10;