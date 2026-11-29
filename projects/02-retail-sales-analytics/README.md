# Retail Sales & Customer Analytics

A one-page Excel dashboard for exploring sales and profitability by month, region, category, and product.

![Sales dashboard](dashboard.png)

## Dataset

- 5,000 order records across 2023–2025, with 15 fields
- Deterministic synthetic data generated with seed 20261129
- No real customer, employer, or client records
- [Download the source CSV](retail_orders_synthetic.csv)

## Workbook

Open [sales_dashboard.xlsx](sales_dashboard.xlsx) in Excel. The Dashboard sheet opens first.

- KPI cards: total sales, total profit, order count, and profit margin
- Four editable charts: monthly sales trend, regional sales, category sales, and leading products
- Year, region, and category dropdowns update the KPI cards and charts together
- Data contains the formatted tblData table, including calculated month, year, and margin fields
- Pivots contains formula-backed summaries used by the charts
- Notes documents the business questions and calculation definitions

The summaries use transparent worksheet formulas, and the dashboard uses dropdown controls in place of native Excel PivotTables and slicers. The leading-product list is ranked on the full dataset; its sales values respond to the selected filters.

## Key results

1. The West contributes **39.1%** of sales, the largest regional share.
2. Technology has the strongest profit margin (**26.3%**); Furniture is lowest (**8.7%**).
3. **November 2025** is the peak month, with **$89,876** in sales.

Overall, the dataset contains **$2,048,395** in sales and **$336,209** in profit, for a **16.4%** overall margin.

## Business questions

1. What are total sales, profit, order count, and profit margin?
2. Which region contributes the most revenue?
3. How do category sales and margins compare?
4. What is the monthly sales trend?
5. Which products lead on sales?

## Reproducibility

The CSV is generated from a fixed seed and is included alongside the workbook. Insights and KPI totals were recalculated from all 5,000 rows. The dashboard filters were checked against a manually aggregated Year × Region × Category slice.
