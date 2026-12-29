# SQL Stage — Nigerian Dairy Sourcing & Procurement Risk Analysis

## Purpose
This stage converts the workbook's Nigerian dairy import data into a small relational database and uses SQL to analyse national sourcing patterns relevant to an Arla Nigeria case study.

## Scope and data integrity
- Input workbook: `Arla_Nigeria_Dairy_Sourcing_Analysis.xlsx`
- Input sheet: `Trade data`
- Product: HS 040221
- Period: 2022–2025
- Records loaded: 68 (4 annual World control totals and 64 partner records).
- Source: World Bank WITS / UN Comtrade, as documented in the original workbook.
- This is national Nigerian import data. It is not Arla Nigeria's internal supplier, purchase-order, inventory or shipment data.

## Units
- Raw trade value: USD thousands.
- Raw quantity: kilograms.
- Views convert trade value to USD and quantity to metric tonnes.
- Unit value is calculated as reported import value divided by reported quantity (USD/kg). It is a customs unit value, not a quoted supplier price.

## Files
- `arla_supply_chain_analysis.sql`: complete SQLite-compatible schema, data inserts, views and suggested queries.
- `arla_supply_chain_analysis.sqlite`: ready-to-query SQLite database.
- `trade_data_clean.csv`: cleaned source table.
- `annual_import_trends.csv`: national annual import trends and year-on-year changes.
- `partner_sourcing_profile.csv`: country-level sourcing values, volumes, shares and unit values.
- `country_rankings.csv`: annual country rankings.
- `sourcing_concentration.csv`: top-three sourcing concentration by year.
- `new_zealand_disruption_scenario.csv`: illustrative 20% disruption scenario.
- `source_reconciliation.csv`: partner totals compared with World control totals.

## SQL analyses included
1. National import value, volume, unit value and year-on-year growth.
2. Partner-country import values, volumes, shares and unit values.
3. Country ranking by import value for each year.
4. Top-three sourcing concentration and largest origin.
5. Illustrative 20% disruption to 2025 New Zealand supply.

## Preliminary results
 year  import_value_usd  import_volume_tonnes  unit_value_usd_per_kg  import_value_yoy_pct  import_volume_yoy_pct
 2022       148487510.0               33509.0                 4.4313                   NaN                    NaN
 2023       127851440.0               29574.7                 4.3230                -13.90                 -11.74
 2024       136483940.0               38271.4                 3.5662                  6.75                  29.41
 2025       209870920.0               57741.5                 3.6347                 53.77                  50.87

### Sourcing concentration
 year  top_three_value_share_pct largest_origin  largest_origin_share_pct
 2022                      93.67    New Zealand                     84.74
 2023                      83.45    New Zealand                     62.32
 2024                      73.44    New Zealand                     42.79
 2025                      84.77    New Zealand                     62.82

### New Zealand scenario
 disruption_pct  nz_baseline_volume_tonnes  nz_baseline_value_usd  volume_affected_tonnes  value_exposed_usd  nz_share_of_total_volume_pct  affected_share_of_total_volume_pct
            0.2                    31823.4            131840530.0                 6364.68         26368106.0                         55.11                               11.02

## Interpretation cautions
- Partner-country data are reported customs origins/partners; do not interpret them as Arla's supplier roster.
- HS 040221 is one dairy product category, not the entire dairy market.
- Year-to-year changes can reflect price, quantity, exchange-rate, trade-policy and reporting effects.
- A 20% disruption is a sensitivity assumption only. It does not model substitution, inventory buffers, alternative supplier capacity, shipping lead times or product reformulation.
- Partner totals may differ slightly from World totals because of rounding and reporting reconciliation.

## How to run
Open `arla_supply_chain_analysis.sqlite` with DB Browser for SQLite, or run the `.sql` script in SQLite. The views can then be queried directly, for example:

```sql
SELECT * FROM v_world_import_trends ORDER BY year;
SELECT * FROM v_country_ranking WHERE year = 2025 ORDER BY value_rank LIMIT 5;
SELECT * FROM v_sourcing_concentration ORDER BY year;
SELECT * FROM v_nz_disruption_scenario_2025;
```