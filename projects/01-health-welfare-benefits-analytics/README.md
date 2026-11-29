# Health & Welfare Benefits Analytics

**Status:** Analysis complete; interactive dashboard preview included. Native Power BI report requires a Power BI Desktop build.  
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
- `sql/` — schema, profiling and quality investigation scripts.
- `data/raw/` — untouched synthetic source files.

## Caveats

Twenty-six plan end dates are blank and remain blank; snapshot analysis treats them as open-ended according to the source dictionary. Status normalization is analytical only. Current raw files show 22 client-mismatched rows versus 20 in the historical Step 1 note; no prior snapshot exists to reconcile the difference. Findings are descriptive, not causal. Business confirmation remains useful for status and open-ended date rules. A native PBIX is not included; Power BI specifications and the interactive HTML dashboard are included instead.

