# Eligibility and Enrollment Analysis

**Reporting date:** 2025-12-31  
**Population:** distinct employee–plan pairs eligible on the reporting date, with plan dates applied where known.  
**Source:** original synthetic CSV files (12,131 rows total).

## Executive summary

At the 2025-12-31 snapshot, **4,203** employee–plan pairs were eligible. **2,182** had a valid active enrollment, for a participation rate of **51.9%**. This is a synthetic practice dataset, not a real benefits population.

Participation by benefit: Dental 48.4%, Medical 58.7%, Vision 42.3%. Aggregate client and location breakdowns are in the dashboard and CSVs.

## Definitions

- Grain: distinct employee–plan pair; duplicate enrollment rows do not inflate the numerator.
- Eligible: eligibility starts by 2025-12-31 and ends on/after that date or is blank; plan starts by that date and ends on/after it or is blank.
- Valid active: status equals `active` after case folding and trimming; coverage spans the snapshot and lies within known plan dates; employee and plan client IDs agree.
- Rate: valid active eligible pairs divided by eligible pairs.
- Blank plan end dates remain blank and are treated as open-ended for the snapshot, following the source dictionary. No imputation is applied.
- Employment status is not a filter because no effective dates are provided. Unknown and in-progress enrollment statuses are not active.

## Sensitivity and data quality

The raw enrollment CSV has 2,621 exact `Active` labels, 4 `active`, and 6 `ACTIVE ` labels with trailing spaces. Trim/case normalization gives 2,182 valid pairs (51.9%); an exact-case rule gives 2,174 (51.7%), a difference of 8 pairs and 0.19 percentage points. Raw values are preserved.

There are 26 blank plan end dates, 11 active-like rows with invalid/out-of-known-plan dates, 22 client-mismatched enrollment rows, and 24 repeated enrollment business keys involving 48 records. Raw rows are retained.

Current raw data shows **22** mismatched rows and 22 employee–plan pairs; the historical Step 1 note recorded 20 rows. Without a prior raw snapshot or import log, the difference is unresolved. The 20 distinct employee-client/plan-client combinations are a different grain and do not reconcile the historical count.

## Interpretation and limits

This is a point-in-time descriptive participation rate, not an explanation of enrollment choices. Client/location differences are descriptive and small groups may be volatile. There is no historical eligibility snapshot or reason-for-election field. Business owners should confirm active-status and blank plan-end semantics before operational use.

## Reproduction

Numbered MySQL scripts are supplied for reproduction. They were not executed here because a MySQL engine was unavailable. Results were independently recomputed from raw CSV records using the rules above. See `powerbi/` for model, measures, dashboard preview and native-report build notes.

