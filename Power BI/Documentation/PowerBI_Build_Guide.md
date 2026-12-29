# Power BI model and build instructions

## 1. Import the tables
In Power BI Desktop, select Home > Get data > Text/CSV and import:
- FactPartnerImports.csv
- FactWorldImports.csv
- DimYear.csv
- DimPartner.csv
- DisruptionScenario.csv

For each query, confirm the column data types:
- Year: Whole number
- Partner: Text
- ImportValueUSD: Decimal number
- ImportVolumeTonnes: Decimal number
- UnitValueUSDPerKg: Decimal number
- DisruptionPct: Whole number

## 2. Create relationships (Model view)
Create one-to-many, single-direction relationships:
- DimYear[Year] -> FactPartnerImports[Year]
- DimYear[Year] -> FactWorldImports[Year]
- DimPartner[Partner] -> FactPartnerImports[Partner]

Do not create a relationship for DisruptionScenario. It is intentionally disconnected so its values can control the scenario measure.

## 3. Add measures
Open DAX_Measures.txt and create each measure using Modeling > New measure.
Format:
- USD measures: Currency, $; 0 decimal places (or $ millions in visuals)
- Percent measures: Percentage, 1 decimal place
- Volume: Decimal, 0 or 1 decimal place
- Unit values: Currency, 2–4 decimal places

## 4. Suggested report pages

### Page 1 — Executive Overview
- Slicer: DimYear[Year]
- KPI cards: Total Import Value USD; Total Import Volume Tonnes; Import Value YoY %; Top 3 Sourcing Share %
- Line chart: Year against Total Import Value USD
- Column chart: Year against Total Import Volume Tonnes
- Donut chart: Partner against Partner Import Value USD (use Top N = 5)

### Page 2 — Origin & Procurement Analysis
- Bar chart: Partner against Partner Import Value USD, filtered by selected year
- Matrix: Partner, Partner Import Value USD, Partner Import Volume Tonnes, Partner Share of Import Value %, Partner Unit Value USD per Kg
- Scatter chart: Partner Import Volume Tonnes vs Partner Unit Value USD per Kg; details = Partner

### Page 3 — Sourcing Risk
- KPI cards: Largest Origin Share %; Top 3 Sourcing Share %; New Zealand Import Volume Tonnes
- Bar chart: Partner Share of Import Value % by Partner
- Slicer: DisruptionScenario[DisruptionPct]
- KPI cards: Scenario Volume Affected Tonnes; Scenario Value Exposed USD; Scenario Affected Share of Total Volume %

### Page 4 — Data & Methodology
- Add text explaining HS 040221, USD/tonne conversion, source coverage and limitations.
- Include a small reconciliation table if needed.

## 5. Apply theme
View > Themes > Browse for themes > select PowerBI_Theme.json.

## 6. Important interpretation notes
- The data is Nigerian national import data, not Arla's internal procurement records.
- HS 040221 is one milk powder category and does not represent the entire dairy market.
- Import unit value is customs value divided by quantity; it is not a supplier quotation or a complete landed-cost measure.
- New Zealand is an origin in the national trade dataset, not a confirmed Arla supplier.
- The disruption scenario is a user-controlled sensitivity analysis. It assumes no substitution and should not be described as a forecast.