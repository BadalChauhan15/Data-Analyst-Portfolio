# Power BI Build Guide

## Current deliverable

`health_welfare_benefits_dashboard.pbix` is an editable Power BI Desktop draft with the five source tables and four relationships. The report page currently contains an employee roster table. It is **not** the completed benefits KPI dashboard: the KPI cards, breakdown visuals, slicers, and visual QA remain outstanding. `dashboard_preview.html` is the completed interactive presentation of the validated aggregates.

## Model review

The loaded model contains `clients`, `employees`, `eligibility`, `enrollments`, and `plans`. The four observed relationships connect eligibility and enrollments to employees and plans. The model has no DAX measures yet. Before using it for the KPI, build a distinct employee-plan snapshot table using the logic in `DAX_MEASURES.dax`, confirm the calculated results against the SQL output, and add the measures.

## Report page to finish

Use `REPORT_LAYOUT.md` and `QA_CHECKLIST.md`. The target snapshot is 2025-12-31. Expected validation values are 4,203 eligible pairs, 2,182 valid active pairs, and 51.9% participation. Do not use raw enrollment row counts as the numerator. Keep employee IDs out of portfolio screenshots and public aggregate views.

## Remaining review

Power BI Desktop was opened and the draft inspected. Automated UI editing did not produce a reliable way to author and validate visuals in this session, so the PBIX is intentionally described as a draft. A human visual check and business confirmation of normalized `Active` status and NULL plan-end handling remain required. Historical mismatch totals also remain unresolved (22 in current raw files versus 20 in the earlier note).

