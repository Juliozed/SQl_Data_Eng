
-- union
-- returns all rows, duplicates removed
SELECT UNNEST([1, 1, 1, 2])
UNION
SELECT UNNEST([1, 1, 3]);

-- returns all rows , duplicates preserved
SELECT UNNEST([1, 1, 1, 2])
UNION ALL
SELECT UNNEST([1, 1, 3]);

-- Intersect 
-- returns only whats common
-- duplicates removed
SELECT UNNEST([1, 1, 1, 2])
Intersect 
SELECT UNNEST([1, 1, 3]);

-- duplictaes preserved
SELECT UNNEST([1, 1, 1, 2])
Intersect all
SELECT UNNEST([1, 1, 3]);

-- returns rows in A not B, duplcates
SELECT UNNEST([1, 1, 1, 2])
EXCEPT
SELECT UNNEST([1, 1, 3]);

SELECT UNNEST([1, 1, 1, 2])
EXCEPT ALL
SELECT UNNEST([1, 1, 3]);


-- final example
-- 2023 job psotings and 2024 jb postings

create temp tables

CREATE TEMP TABLE jobs_2023 AS 
SELECT * 
FROM job_postiings_fact;



