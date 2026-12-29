# Nigeria Milk Powder Supply Chain Analytics
### Arla Foods case study | Independent portfolio project

An end-to-end supply chain analytics project examining Nigeria's milk powder import market, sourcing concentration, import unit values and exposure to supply disruptions. The analysis uses national trade statistics rather than confidential Arla Foods procurement records.

## Business objective

Assess how a dairy business operating in Nigeria could use market intelligence to inform procurement diversification, cost benchmarking, contingency planning and demand and supply planning.

## Data and methodology

- Source: World Bank WITS / UN Comtrade, Nigeria import data, 2022–2025.
- Product scope: HS 040221 (milk and cream in solid forms, fat content above 1.5%, without added sugar or other sweetening matter).
- Excel: data preparation, exploratory analysis and validation.
- SQL (SQLite): annual trends, country rankings, sourcing concentration, unit values and disruption scenarios.
- Power BI: relational model, DAX measures, interactive year filtering and scenario simulation.

National totals and country-level records are maintained separately to avoid double-counting. Import unit values are calculated as import value in USD divided by quantity in kilograms. Sourcing shares use the national import value as denominator. The disruption model assumes a percentage reduction in New Zealand's recorded import volume, without immediate replacement from other sources.

## Key findings: 2025

| Indicator | Result |
|---|---:|
| Total national import value | $209.87 million |
| Total national import volume | 57,741.5 tonnes |
| Year-on-year import value growth | 53.8% |
| Top three sourcing countries' value share | 84.77% |
| New Zealand's value share | 62.82% |
| New Zealand's import volume | 31,823.4 tonnes |
| National weighted import unit value | $3.63/kg |
| Potential volume affected under 20% New Zealand disruption | 6,365 tonnes |
| Share of national volume potentially affected | 11.02% |

The top three countries by value were New Zealand, China and Germany. New Zealand's unit value ($4.14/kg) exceeded the national weighted average ($3.63/kg), highlighting a market-level benchmarking opportunity rather than a guaranteed saving.

## Dashboard

1. Executive Overview — annual trends, national KPIs and top sourcing countries.
2. Sourcing & Procurement — country shares and unit value comparisons.
3. Supply Chain Risk — selectable disruption rates with estimated affected volume and share.
4. Strategic Insights — findings and recommendations for sourcing, procurement and planning.

## Recommendations

- Qualify alternative sourcing markets and assess supplier reliability, capacity and product specifications.
- Compare total landed cost rather than using import unit values as actual supplier prices.
- Develop contingency agreements and assess appropriate safety stock using real lead times and demand variability.
- Monitor volumes, prices and exchange-rate exposure separately when planning procurement.

## Suggested repository contents

Upload the files already created during each stage alongside this README:

| File | Purpose |
|---|---|
| Arla_Nigeria_Supply_Chain_Analytics.pbix | Interactive Power BI report |
| Arla_Nigeria_Supply_Chain_Analytics.pdf | Four-page static report |
| Arla_Nigeria_Dairy_Sourcing_Analysis.xlsx | Excel analysis |
| Arla_Supply_Chain_SQL_Stage.zip | SQLite database, queries and outputs |
| Arla_PowerBI_Stage.zip | Model input data, measures and build documentation |

Open the PBIX in Power BI Desktop on Windows. If refreshing on another computer, update the CSV source paths in Power Query to the locally extracted data files. The PDF can be viewed without Power BI.

## Limitations

This is an independent case study, not an analysis commissioned by Arla Foods. National import data cannot establish Arla's suppliers, costs, market share, stock levels, lead times or sales demand. Trade unit values reflect the product mix and aggregate recorded import values; they do not represent contracted supplier prices. Expenditure growth alone is not evidence of demand growth. The disruption calculation is a sensitivity analysis, not a forecast or an observed shortage. The 2025 strategic recommendations and named sourcing groups are fixed to that year's findings.

## Skills demonstrated

Excel • SQL • SQLite • Power Query • Data modelling • DAX • Power BI • Procurement analytics • Supply risk analysis • Business communication
