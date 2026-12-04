# FP&A Manufacturing Analytics: Budget vs Actual, Forecast, and Scenario Analysis

## Overview

This project simulates the work of an FP&A analyst at a fictional manufacturing company - Midwest Precision Components. With a synthetic dataset, I used SQL, Excel, and Power BI to present FY2025 results, forecasts, and a scenario analysis.

Midwest Precision Components has three plants (Akron, Houston, Knoxville) along with three product lines (Industrial Valves, Fittings, and Custom Assemblies). The analysis explains why FY2025 revenue beat budget while EBITDA missed. Tables and visuals are provided in Excel and Power BI.

Full screenshots of the Power BI report, SQL query, and Excel workbook are at the [bottom of this page](#power-bi-report--excel-workbook).

## Data & Tools

* 📅 Dataset timeline: 2023 - 2025 actuals and budget; 2026 budget
* 🗂️ Data Tables: three fact tables (headcount, pnl, production) and four dimension tables (account, date, plant, product)
* 🐍 Python: synthetic dataset (script written with Claude)
* 🐘 PostgreSQL: database and SQL for data export
* 📗 Excel: assumptions, budget vs actual, revenue bridge, margin analysis, driver-based 12 month forecast, scenarios (base, upside, downside)
* 📊 Power BI: four page dashboard (executive summary, plant & product performance, revenue bridge, forecast & scenarios)  

## Analysis: FY2025 Results

FY2025 net sales beat budget by $12.6M (+6.8%), but EBITDA missed by $4.6M (-15.3%). Gross margin came in 4.0 points below budget, due mainly to Fittings price erosion and the rising Houston plant scrap rate, with both worsening through the end of year. The base forecast puts FY2026 EBITDA at $25.0M, $6.3M below the $31.2M budget.

### Results vs Budget

<br>

<p align="left">
  <img src="screenshots/BvA_2025.png" alt="Budget vs Actual 2025" width="650">
</p>


### What Drove the Miss

Volume added $20.5M of revenue, while mix (-$3.5M) and price (-$4.4M) gave back $7.9M.

<br>

<p align="left">
  <img src="screenshots/rev_bridge.png" alt="Revenue Bridge" width="600">
</p>

<br>

Fittings showed strong volume growth of 12.2% vs budget. However, ASP (average selling price) fell 6.9% vs budget, and gross margin compressed significantly to 22.7% against a budgeted 31.4%. This margin compression cost $4.4M of EBITDA, and Fittings gross margin fell to a new low of 20.5% in December.

<br>

<p align="left">
  <img src="screenshots/fittings.png" alt="Fittings" width="700">
</p>

<p align="left">
  <img src="screenshots/fittings_gm.png" alt="Fittings Gross Margin" width="700">
</p>

<br>

Houston’s scrap rate continued to climb in 2025, reaching a high of 7.7% in December. This compares unfavorably to the ~2% scrap rates at Akron and Knoxville. Houston’s high scrap rate led scrap costs to come in $1.8M over budget.

<br>

<p align="left">
  <img src="screenshots/scrap_data.png" alt="Scrap Data" width="700">
</p>

<p align="left">
  <img src="screenshots/scrap_rates.png" alt="Scrap Rates" width="700">
</p>

<br>

Knoxville (+$0.2M) and Custom Assemblies (+$0.4M) beat budget but could not offset the larger miss from Fittings.

<br>

<p align="left">
  <img src="screenshots/plant_product_variance.png" alt="Plant x Product Variance" width="500">
</p>

### FY2026 Outlook

Only the Upside case gets back near the $31.2M EBITDA budget, and it requires both problems to be fixed.

* **Upside:**   Fittings pricing holds; Houston scrap remediated
* **Base:**     Fittings price erosion continues; scrap rate remains flat; materials and wages +3% 
* **Downside:** Deeper discounting on Fittings, pricing flat on rest; volume flat besides Fittings (+2%); scrap rate worsens; higher materials and wages

<br>

<p align="left">
  <img src="screenshots/scenarios.png" alt="Scenarios" width="800">
</p>

<p align="left">
  <img src="screenshots/forecast.png" alt="Forecast" width="800">
</p>

<br>

### Recommendations

1. **Focus on Houston scrap remediation.** Create a realistic timeline for targeted scrap rates. Track scrap rate at a weekly cadence and report progress.
2. **Review Fittings pricing.** Since volume gains are not covering the margin loss, investigate the competitive landscape and figure out a pricing strategy that will maximize this product's profitability.
3. **Reset the budget.** The Base forecast puts EBITDA $6.3M below budget. Given the worsening Houston scrap rate and Fittings gross margin through EOY, consider resetting the budget to a lower level unless there is high confidence in the outlook for both of these issues.  

<br>

## Power BI Report + Excel Workbook

Executive Summary

<p align="left">
  <img src="screenshots/pbi_executive_summary.png" alt="Executive Summary" width="800">
</p>

---

Plant & Product Performance

<p align="left">
  <img src="screenshots/pbi_plant_and_product.png" alt="Plant and Product" width="800">
</p>

---

Revenue Bridge

<p align="left">
  <img src="screenshots/pbi_revenue_bridge.png" alt="Revenue Bridge" width="800">
</p>

---

Forecast & Scenarios

<p align="left">
  <img src="screenshots/pbi_forecast_and_scenarios.png" alt="Forecast and Scenarios" width="800">
</p>

---

Query for Excel Data tab

<p align="left">
  <img src="screenshots/postgresql_query.png" alt="Query" width="800">
</p>

---

Assumptions

<p align="left">
  <img src="screenshots/excel_assumptions.png" alt="Assumptions" width="800">
</p>

---

Budget vs Actual

<p align="left">
  <img src="screenshots/excel_BvA.png" alt="Budget vs. Actual" width="800">
</p>

---

Revenue Bridge

<p align="left">
  <img src="screenshots/excel_rev_bridge.png" alt="Revenue Bridge" width="800">
</p>

---

Margin Analysis

<p align="left">
  <img src="screenshots/excel_margin_analysis.png" alt="Margin Analysis" width="800">
</p>

---

Forecast

<p align="left">
  <img src="screenshots/excel_forecast.png" alt="Forecast" width="800">
</p>

---

Scenarios

<p align="left">
  <img src="screenshots/excel_scenarios.png" alt="Scenarios" width="800">
</p>

---

Checks

<p align="left">
  <img src="screenshots/excel_checks.png" alt="Checks" width="800">
</p>

---

Data

<p align="left">
  <img src="screenshots/excel_data.png" alt="Data" width="800">
</p>

---

Power BI Export

<p align="left">
  <img src="screenshots/excel_pbi_export.png" alt="PBI Export" width="400">
</p>

