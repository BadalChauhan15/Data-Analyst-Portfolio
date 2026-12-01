# Project Progress

## Project 1 — Health & Welfare Benefits Analytics

### Completed

- Dataset profiling and quality investigation documented; SQL reproduction scripts are included.
- Snapshot logic and aggregate results recomputed at distinct employee-plan grain for 2025-12-31.
- KPI: 4,203 eligible pairs; 2,182 valid active pairs; 51.9% participation. Exact-case sensitivity: 2,174 pairs (51.7%).
- Benefit, client, location, and monthly-start aggregates are included.
- Interactive aggregate-only HTML dashboard preview is complete.
- Power BI Desktop draft is included with five imported source tables and four relationships. Its current report page is an employee roster, not the finished KPI dashboard.
- Power BI build guide, report layout, QA checklist, and DAX calculated-table/measure specification now describe the actual draft and remaining work.

### Open items

- Finish KPI cards, breakdown visuals, and slicers in the native PBIX; validate its KPI against SQL and visually review the page.
- Obtain business confirmation for case-normalized `Active` status and NULL plan-end treatment.
- Reconcile 22 current mismatch rows against the earlier Step 1 count of 20 if the historical snapshot becomes available.
- MySQL scripts have not been executed in the authoring environment.

## Project 2 — Retail Sales & Customer Analytics

See the project folder README; the Excel dashboard project is recorded as completed.

## Project 3 — Operations Data Quality Analytics

Planned; see the project folder README.

