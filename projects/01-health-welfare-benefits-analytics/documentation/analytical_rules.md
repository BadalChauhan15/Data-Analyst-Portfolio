# Analytical Rules and Caveats

- Snapshot date: 2025-12-31; grain: distinct employee_id + plan_id.
- Eligibility and plan start must be on/before snapshot; end date must be on/after snapshot or NULL.
- Valid active status uses LOWER(TRIM(enrollment_status)) = 'active'; raw labels remain unchanged.
- Coverage must span snapshot and fit within known plan bounds. Employee and plan client IDs must match.
- Numerator: distinct eligible pairs with at least one qualifying active enrollment. Denominator: eligible distinct pairs.
- The 26 blank plan end dates remain NULL and are treated as open-ended for snapshot analysis per source dictionary.
- Do not filter employment status without effective dates; unknown and in-progress are not active.
- Current mismatch count: 22 rows / 22 employee-plan pairs / 20 client-pair combinations. Historical count 20 remains unresolved.

