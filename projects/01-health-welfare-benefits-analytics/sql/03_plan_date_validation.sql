-- Step 2, Task 5: plan and coverage date validation (MySQL 8.0+)
USE benefits_analytics;
SET @snapshot_date = DATE('2025-12-31');

-- Blank source plan end dates remain NULL; count and inspect them.
SELECT COUNT(*) AS blank_plan_end_date_count FROM plans WHERE end_date IS NULL;
SELECT plan_id, client_id, benefit_type, effective_date, end_date
FROM plans WHERE end_date IS NULL ORDER BY plan_id;

-- Reversed plan windows.
SELECT plan_id, effective_date, end_date
FROM plans WHERE end_date IS NOT NULL AND effective_date > end_date;

-- Active-like enrollment rows whose coverage misses the snapshot or falls
-- outside known plan bounds. This identifies exceptions; it does not repair them.
SELECT e.enrollment_id, e.employee_id, e.plan_id, e.enrollment_status,
       e.coverage_start_date, e.coverage_end_date,
       p.effective_date AS plan_start, p.end_date AS plan_end
FROM enrollments e JOIN plans p ON p.plan_id=e.plan_id
WHERE LOWER(TRIM(e.enrollment_status))='active'
  AND (e.coverage_start_date IS NULL OR e.coverage_start_date>@snapshot_date
       OR (e.coverage_end_date IS NOT NULL AND e.coverage_end_date<@snapshot_date)
       OR e.coverage_start_date<p.effective_date
       OR (p.end_date IS NOT NULL AND e.coverage_start_date>p.end_date)
       OR (p.end_date IS NOT NULL AND (e.coverage_end_date IS NULL OR e.coverage_end_date>p.end_date)));

