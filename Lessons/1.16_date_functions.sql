
-- EXTRACT() - date, month, year/
SELECT
    job_posted_date,
    job_posted_date::DATE as date,
    job_posted_date::TIME as time,
    job_posted_date::TIMESTAMP as timestamp,
    job_posted_date::TIMESTAMPTZ as time_zone
FROM
    job_postings_fact
LIMIT 10;

SELECT
    EXTRACT(YEAR FROM job_posted_date) as job_posted_year,
    EXTRACT(MONTH FROM job_posted_date) as job_posted_month,
    COUNT(job_id) AS job_count
    
FROM
    job_postings_fact
WHERE job_title_short = 'Data Engineer'
GROUP BY
    EXTRACT(MONTH FROM job_posted_date),
    EXTRACT(YEAR FROM job_posted_date)
ORDER BY
    job_posted_year, job_posted_month;

-- DATE_TRUNC

SELECT
    job_posted_date,
    DATE_TRUNC('month', job_posted_date) as job_posted_month
FROM 
    job_postings_fact
ORDER BY RANDOM()
LIMIT 10;


SELECT
    job_posted_date,
    DATE_TRUNC('year', job_posted_date) AS truncated_year,
    DATE_TRUNC('quarter', job_posted_date) AS truncated_quarter,
    DATE_TRUNC('month', job_posted_date) AS truncated_month,
    DATE_TRUNC('week', job_posted_date) AS truncated_week,
    DATE_TRUNC('day', job_posted_date) AS truncated_day
FROM
    job_postings_fact
ORDER BY 
    RANDOM()
LIMIT 10;

-- re-do 1st probelm using date_trunc()

SELECT
    DATE_TRUNC('month', job_posted_date) as job_posted_month,
    COUNT(job_id) AS job_count
FROM
    job_postings_fact
WHERE job_title_short = 'Data Engineer'
    AND EXTRACT(YEAR FROM job_posted_date) = 2024
GROUP BY
    DATE_TRUNC('month', job_posted_date) 
ORDER BY
    job_posted_month;

-- Time Zone

SELECT
    '2026-01-01 00:00:00+00'::TIMESTAMPTZ AT TIME ZONE 'CST';


-- jobs in new york ny. 
SELECT
    job_title_short,
    job_location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
FROM
    job_postings_fact
WHERE 
    job_location = 'New York, NY';

-- extract hour
SELECT
    EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST') as job_posted_hour,
    COUNT(job_id)
FROM
    job_postings_fact
WHERE 
    job_location = 'New York, NY'
GROUP BY 
    EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST')
ORDER BY 
    job_posted_hour;