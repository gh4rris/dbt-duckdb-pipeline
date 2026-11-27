WITH totals AS (
    SELECT month, sum(postings) AS total_postings
    FROM {{ ref('jobs_per_month') }}
    GROUP BY month
),
remote AS (
    SELECT date_trunc('month', search_date) AS month, count(*) AS remote_postings
    FROM {{ ref('job_postings') }}
    WHERE job_work_from_home
    GROUP BY month
)
SELECT
    month,
    total_postings,
    remote_postings,
    round(100 * remote_postings / total_postings, 1) AS pct_remote
FROM totals
JOIN remote USING (month)
ORDER BY month