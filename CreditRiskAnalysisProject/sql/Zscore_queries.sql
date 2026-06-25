
WITH quartely AS(
	SELECT
    issue_quarter AS period,
	COUNT(*) AS total_loans,
	ROUND(100.0 * SUM(is_default) / COUNT(*), 4) AS default_loans_rate
    FROM loans
    GROUP BY issue_quarter
    HAVING total_loans > 100
),

 rolling_states AS(
	SELECT 
    period,
    total_loans,
    default_loans_rate,
    avg(default_loans_rate) over(
		ORDER BY period
        ROWS BETWEEN 3 PRECEDING AND CURRENT ROW
    ) AS rolling_mean,
    stddev_pop(default_loans_rate) over(
    ORDER BY period
	ROWS BETWEEN 3 PRECEDING AND CURRENT ROW
	) AS rolling_std
    FROM quartely
 ),
 
 zscore AS (
	SELECT 
		period,
		total_loans,
		default_loans_rate,
        rolling_mean,
        CASE
			WHEN rolling_std is null or rolling_std = 0 THEN null
            ELSE round((default_loans_rate - rolling_mean) / rolling_std,3) 
        END AS z_score
    FROM rolling_states
 )
 
 SELECT 
	period,
	total_loans,
	default_loans_rate,
	rolling_mean,
    z_score,
    CASE
		WHEN ABS(z_score) > 2 THEN 'ANOMALY'
        WHEN ABS(z_score) > 1.5 THEN 'WARNING'
        ELSE 'Normal'
    END AS status
 FROM zscore
 ORDER BY period;
 
 

