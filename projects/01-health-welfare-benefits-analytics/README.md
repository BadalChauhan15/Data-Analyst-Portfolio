# Health & Welfare Benefits Analytics

**Status:** Analysis and interactive preview complete. A native Power BI draft is included; the final KPI and breakdown report page still needs completion and visual review.  
**Data:** Synthetic dataset (12,131 rows).  
**Question:** What share of eligible employee-plan pairs had valid active coverage on 2025-12-31, and how did participation vary by client, benefit, and location?

## Snapshot result

- Eligible pairs: **4,203**
- Valid active pairs: **2,182**
- Participation rate: **51.9%**
- Exact-case sensitivity: **2,174 pairs (51.7%)**

## Deliverables

- `results/eligibility_enrollment_analysis.md` — methods, findings, caveats, reproduction.
- `results/` — aggregate benefit, client, location and monthly-start CSVs.
- `powerbi/dashboard_preview.html` — interactive dashboard preview.
- `powerbi/` — model, measures, layout and build/QA guides.
- `powerbi/health_welfare_benefits_dashboard.pbix` — native draft with the five imported tables and an initial employee roster page.
- `sql/` — schema, profiling and quality investigation scripts.
- `data/raw/` — untouched synthetic source files.

## Caveats

Twenty-six plan end dates are blank and remain blank; snapshot analysis treats them as open-ended according to the source dictionary. Status normalization is analytical only. Current raw files show 22 client-mismatched rows versus 20 in the historical Step 1 note; no prior snapshot exists to reconcile the difference. Findings are descriptive, not causal. Business confirmation remains useful for status and open-ended date rules. The native PBIX is an early draft and does not yet present the validated snapshot KPI or the planned benefit/client/location breakdowns. Finish and visually review the report page in Power BI Desktop before treating the native dashboard as complete.

