-- Snapshot eligibility and enrollment analysis (MySQL 8.0+)
-- Raw tables are read only. Duplicate qualifying rows collapse to employee-plan grain.
USE benefits_analytics;
SET @snapshot_date = DATE('2025-12-31');

WITH eligible_pairs AS (
  SELECT DISTINCT el.employee_id, el.plan_id
  FROM eligibility el
  JOIN plans p ON p.plan_id=el.plan_id
  WHERE el.eligibility_status='Eligible'
    AND el.eligibility_start_date<=@snapshot_date
    AND el.eligibility_end_date>=@snapshot_date
    AND p.effective_date<=@snapshot_date
    AND (p.end_date IS NULL OR p.end_date>=@snapshot_date)
), valid_active_pairs AS (
  SELECT DISTINCT e.employee_id, e.plan_id
  FROM enrollments e
  JOIN eligible_pairs ep ON ep.employee_id=e.employee_id AND ep.plan_id=e.plan_id
  JOIN employees emp ON emp.employee_id=e.employee_id
  JOIN plans p ON p.plan_id=e.plan_id
  WHERE LOWER(TRIM(e.enrollment_status))='active'
    AND e.coverage_start_date<=@snapshot_date
    AND (e.coverage_end_date IS NULL OR e.coverage_end_date>=@snapshot_date)
    AND e.coverage_start_date>=p.effective_date
    AND (p.end_date IS NULL OR e.coverage_start_date<=p.end_date)
    AND (p.end_date IS NULL OR (e.coverage_end_date IS NOT NULL AND e.coverage_end_date<=p.end_date))
    AND emp.client_id=p.client_id
)
SELECT (SELECT COUNT(*) FROM eligible_pairs) AS eligible_pairs,
       (SELECT COUNT(*) FROM valid_active_pairs) AS valid_active_pairs,
       ROUND(100.0*(SELECT COUNT(*) FROM valid_active_pairs)/NULLIF((SELECT COUNT(*) FROM eligible_pairs),0),2) AS enrollment_rate_pct;

-- Strict case-sensitive sensitivity: should be compared with normalized KPI.
WITH eligible_pairs AS (
  SELECT DISTINCT el.employee_id, el.plan_id
  FROM eligibility el JOIN plans p ON p.plan_id=el.plan_id
  WHERE el.eligibility_status='Eligible' AND el.eligibility_start_date<=@snapshot_date
    AND el.eligibility_end_date>=@snapshot_date AND p.effective_date<=@snapshot_date
    AND (p.end_date IS NULL OR p.end_date>=@snapshot_date)
)
SELECT COUNT(DISTINCT CONCAT(e.employee_id,'|',e.plan_id)) AS strict_case_valid_pairs
FROM enrollments e JOIN eligible_pairs ep ON ep.employee_id=e.employee_id AND ep.plan_id=e.plan_id
JOIN employees emp ON emp.employee_id=e.employee_id JOIN plans p ON p.plan_id=e.plan_id
WHERE BINARY e.enrollment_status=BINARY 'Active'
  AND e.coverage_start_date<=@snapshot_date
  AND (e.coverage_end_date IS NULL OR e.coverage_end_date>=@snapshot_date)
  AND e.coverage_start_date>=p.effective_date
  AND (p.end_date IS NULL OR (e.coverage_start_date<=p.end_date AND e.coverage_end_date IS NOT NULL AND e.coverage_end_date<=p.end_date))
  AND emp.client_id=p.client_id;

-- Participation by benefit; pair grain is preserved before aggregation.
WITH eligible_pairs AS (
  SELECT DISTINCT el.employee_id, el.plan_id
  FROM eligibility el JOIN plans p ON p.plan_id=el.plan_id
  WHERE el.eligibility_status='Eligible' AND el.eligibility_start_date<=@snapshot_date
    AND el.eligibility_end_date>=@snapshot_date AND p.effective_date<=@snapshot_date
    AND (p.end_date IS NULL OR p.end_date>=@snapshot_date)
), active_pairs AS (
  SELECT DISTINCT e.employee_id, e.plan_id
  FROM enrollments e JOIN eligible_pairs ep ON ep.employee_id=e.employee_id AND ep.plan_id=e.plan_id
  JOIN employees emp ON emp.employee_id=e.employee_id JOIN plans p ON p.plan_id=e.plan_id
  WHERE LOWER(TRIM(e.enrollment_status))='active' AND e.coverage_start_date<=@snapshot_date
    AND (e.coverage_end_date IS NULL OR e.coverage_end_date>=@snapshot_date)
    AND e.coverage_start_date>=p.effective_date
    AND (p.end_date IS NULL OR (e.coverage_start_date<=p.end_date AND e.coverage_end_date IS NOT NULL AND e.coverage_end_date<=p.end_date))
    AND emp.client_id=p.client_id
)
SELECT p.benefit_type, COUNT(*) AS eligible_pairs,
       SUM(ap.employee_id IS NOT NULL) AS valid_active_pairs,
       ROUND(100.0*SUM(ap.employee_id IS NOT NULL)/COUNT(*),2) AS enrollment_rate_pct
FROM eligible_pairs ep JOIN plans p ON p.plan_id=ep.plan_id
LEFT JOIN active_pairs ap ON ap.employee_id=ep.employee_id AND ap.plan_id=ep.plan_id
GROUP BY p.benefit_type ORDER BY p.benefit_type;

