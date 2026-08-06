-- most optimal, balance salary and demand.
-- remote, salary and in demand. 
-- ranking column, demand count and med salary


SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg),0) as median_salary, 
    COUNT(jpf.*) AS actual_demand_count,
    ROUND(LN(COUNT(jpf.*)),2) as ln_demand_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)))/1_000_000,2) as optimal_score
FROM
    data_jobs.job_postings_fact as jpf
inner join data_jobs.skills_job_dim as sjd 
    on jpf.job_id = sjd.job_id
inner join data_jobs.skills_dim as sd 
    on sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer' 
    AND
    jpf.job_work_from_home = True
    AND
    jpf.salary_year_avg IS NOT NULL
group by
    sd.skills
HAVING COUNT(jpf.*) > 100
order by optimal_score desc 
limit 25;

/*
┌────────────┬───────────────┬─────────────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ actual_demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │        int64        │     double      │    double     │
├────────────┼───────────────┼─────────────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │                 193 │            5.26 │          0.97 │
│ python     │      135000.0 │                1133 │            7.03 │          0.95 │
│ sql        │      130000.0 │                1128 │            7.03 │          0.91 │
│ aws        │      137320.0 │                 783 │            6.66 │          0.91 │
│ airflow    │      150000.0 │                 386 │            5.96 │          0.89 │
│ spark      │      140000.0 │                 503 │            6.22 │          0.87 │
│ snowflake  │      135500.0 │                 438 │            6.08 │          0.82 │
│ kafka      │      145000.0 │                 292 │            5.68 │          0.82 │
│ azure      │      128000.0 │                 475 │            6.16 │          0.79 │
│ java       │      135000.0 │                 303 │            5.71 │          0.77 │
│ scala      │      137290.0 │                 247 │            5.51 │          0.76 │
│ kubernetes │      150500.0 │                 147 │            4.99 │          0.75 │
│ git        │      140000.0 │                 208 │            5.34 │          0.75 │
│ databricks │      132750.0 │                 266 │            5.58 │          0.74 │
│ redshift   │      130000.0 │                 274 │            5.61 │          0.73 │
│ gcp        │      136000.0 │                 196 │            5.28 │          0.72 │
│ hadoop     │      135000.0 │                 198 │            5.29 │          0.71 │
│ nosql      │      134415.0 │                 193 │            5.26 │          0.71 │
│ pyspark    │      140000.0 │                 152 │            5.02 │           0.7 │
│ docker     │      135000.0 │                 144 │            4.97 │          0.67 │
│ mongodb    │      135750.0 │                 136 │            4.91 │          0.67 │
│ r          │      134775.0 │                 133 │            4.89 │          0.66 │
│ go         │      140000.0 │                 113 │            4.73 │          0.66 │
│ bigquery   │      135000.0 │                 123 │            4.81 │          0.65 │
│ github     │      135000.0 │                 127 │            4.84 │          0.65 │
└────────────┴───────────────┴─────────────────────┴─────────────────┴───────────────┘
  25 rows                                                                  5 columns

Here's a breakdown of the most optimal skills for Data Engineers, based on both high demand and high salaries:

Top Skills by Optimal Score:
- Terraform leads the list with a $184K median salary and 193 postings, resulting in the highest overall "optimal score".
- Python and SQL dominate demand (over 1100 postings each), with strong median salaries of $135K and $130K, respectively.
- AWS (783 postings, $137K median), Spark (503 postings, $140K median), and Airflow (386 postings, $150K median) are all highly sought-after cloud and big data technologies.
- Kafka offers high compensation ($145K median) and solid demand (292 postings).
- Tools like Snowflake, Azure, and Databricks each have 250–475 postings and median salaries between $128–$137K.

DevOps & Engineering Tools:
- Airflow ($150K), Kubernetes ($150.5K), and Docker ($135K) stand out for their mix of demand and top median salaries.
- Git ($140K/208 postings) and Github ($135K/127 postings) have broad utility and competitive compensation.

Noteworthy Languages:
- Java (303 postings, $135K median) and Scala (247 postings, $137K median) remain strong choices for well-paid data engineering roles.
- Go ($140K/113 postings) is another programming language with excellent compensation.

Databases & Cloud:
- Redshift ($130K/274 postings), GCP ($136K/196 postings), Hadoop ($135K/198 postings), NoSQL ($134.4K/193 postings), and MongoDB ($135.8K/136 postings) add to a well-rounded data engineering skill set.
- R, Pyspark, and BigQuery each deliver competitive salaries and meet the threshold for demand.

Summary:
Skills that consistently appear near the top balance a strong combination of market demand (job security) and financial benefit. Python, SQL, AWS, Spark, Airflow, and Terraform are particularly strategic for both immediate opportunities and longer-term career growth in data engineering.

*/



