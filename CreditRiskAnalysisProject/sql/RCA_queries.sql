SELECT 
	purpose,
    count(*) as total_loans,
    round(100.0 * sum(is_default) / count(*),2) as default_loans_rate,
    round(avg(dti),2) as avg_dti
FROM loans
GROUP BY purpose
ORDER BY default_loans_rate DESC;

SELECT
	CASE
		WHEN dti<10 THEN "0-10"
        WHEN dti < 20  THEN '10-20'
        WHEN dti < 30  THEN '20-30'
        WHEN dti < 40  THEN '30-40'
        ELSE '40+'
	END AS dti_bucket,
    count(*) as total_loans,
    round(100.0 * sum(is_default) / count(*),2) as default_loans_rate
FROM loans
WHERE dti is not null
GROUP BY dti_bucket;

SELECT 
	addr_state,
    count(*) as total_loans,
    round(100.0 * sum(is_default) / count(*),2) as default_loans_rate,
    round(avg(dti),2) as avg_dti
FROM loans
GROUP BY addr_state
HAVING count(*) > 1000
ORDER BY default_loans_rate DESC
LIMIT 10;

SELECT 
	grade,
    purpose,
    count(*) as total_loans,
    round(100.0 * sum(is_default) / count(*),2) as default_loans_rate
FROM loans
WHERE grade in ('B','C','D')
GROUP BY grade, purpose
HAVING count(*)>200
ORDER BY grade, default_rate_pct DESC;