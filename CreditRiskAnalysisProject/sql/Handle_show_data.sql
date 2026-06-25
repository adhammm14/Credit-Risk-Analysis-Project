USE credit_risk;

ALTER TABLE loans
    ADD COLUMN is_default    TINYINT,
    ADD COLUMN issue_year    INT,
    ADD COLUMN issue_quarter VARCHAR(10);

UPDATE loans SET
    is_default = CASE
        WHEN loan_status IN ('Charged Off', 'Default', 'Late (31-120 days)') THEN 1
        ELSE 0
    END,
    issue_year = CAST(RIGHT(issue_d, 4) AS UNSIGNED),
    issue_quarter = CONCAT(
        RIGHT(issue_d, 4), '-Q',
        CASE LEFT(issue_d, 3)
            WHEN 'Jan' THEN 1 WHEN 'Feb' THEN 1 WHEN 'Mar' THEN 1
            WHEN 'Apr' THEN 2 WHEN 'May' THEN 2 WHEN 'Jun' THEN 2
            WHEN 'Jul' THEN 3 WHEN 'Aug' THEN 3 WHEN 'Sep' THEN 3
            WHEN 'Oct' THEN 4 WHEN 'Nov' THEN 4 WHEN 'Dec' THEN 4
        END
    );

SELECT
    COUNT(*)                                        AS total_loans,
    SUM(is_default)                                 AS total_defaults,
    ROUND(100.0 * SUM(is_default) / COUNT(*), 2)   AS overall_default_rate_pct,
    MIN(issue_year)                                 AS earliest_year,
    MAX(issue_year)                                 AS latest_year
FROM loans;

SELECT 
	count(*) as total_loans, 
	sum(is_default) as defaults,
    round(100.0 * sum(is_default) / count(*),2) as default_rate_pct,
    round(avg(int_rate),2) as avg_interest_rate,
    round(avg(dti),2) as avg_dti
FROM loans;

SELECT
	grade,
    sum(is_default) as defaults_per_grade,
	ROUND(100.0 * SUM(is_default) / COUNT(*), 2)       AS default_rate_pct,
    ROUND(AVG(int_rate), 2)                             AS avg_interest_rate
FROM loans
GROUP BY grade
ORDER BY grade;

SELECT
    issue_year,
    COUNT(*)                                            AS loan_count,
    ROUND(100.0 * SUM(is_default) / COUNT(*), 2)       AS default_rate_pct
FROM loans
GROUP BY issue_year
ORDER BY default_rate_pct DESC;