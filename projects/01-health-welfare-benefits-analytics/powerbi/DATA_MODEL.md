# Power BI Data Model

Keep `FactEligibility` at eligibility-record grain and `FactEnrollment` at enrollment-record grain. Dimensions: `DimEmployee` (employee_id), `DimPlan` (plan_id), `DimClient` (client_id), and a date table. Relate dimensions to each fact with single-direction filters; avoid direct many-to-many fact joins. Build a distinct employee-plan snapshot bridge after applying eligibility and plan validity. Retain raw values for quality reporting. The numerator must require employee/plan client agreement; mismatches remain visible in a quality view. Full rules are in `documentation/analytical_rules.md`.

