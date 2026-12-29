-- Arla Nigeria case study: Nigerian dairy import sourcing analysis
-- Database: SQLite 3
-- Source: User-provided Arla_Nigeria_Dairy_Sourcing_Analysis.xlsx, "Trade data" sheet
-- Original source records: World Bank WITS / UN Comtrade, HS 040221, 2022-2025.
-- Scope note: This is Nigerian national trade data, NOT Arla Nigeria's internal procurement data.
-- Units in source: trade_value_usd_thousands = USD thousands; quantity_kg = kilograms.
-- USD and tonnes are derived in views below.

PRAGMA foreign_keys = ON;

DROP VIEW IF EXISTS v_nz_disruption_scenario_2025;
DROP VIEW IF EXISTS v_sourcing_concentration;
DROP VIEW IF EXISTS v_country_ranking;
DROP VIEW IF EXISTS v_partner_sourcing;
DROP VIEW IF EXISTS v_world_import_trends;
DROP TABLE IF EXISTS raw_imports;

CREATE TABLE raw_imports (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    year INTEGER NOT NULL CHECK (year BETWEEN 2022 AND 2025),
    partner TEXT NOT NULL,
    trade_value_usd_thousands REAL NOT NULL CHECK (trade_value_usd_thousands >= 0),
    quantity_kg INTEGER NOT NULL CHECK (quantity_kg >= 0),
    hs_code TEXT NOT NULL,
    record_type TEXT NOT NULL CHECK (record_type IN ('World total', 'Partner'))
);

-- Insert the 68 source records here.
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'World', 148487.510000, 33509000, '040221', 'World total');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'New Zealand', 125828.900000, 28242800, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Uruguay', 6885.010000, 1217920, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Ireland', 6374.200000, 1544660, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Germany', 3387.330000, 835219, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'France', 1879.150000, 449583, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Netherlands', 1528.350000, 393698, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Denmark', 1350.490000, 391338, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Niger', 581.620000, 160000, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Belgium', 324.840000, 87780, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'China', 228.420000, 135000, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Poland', 117.740000, 50800, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2022, 'Saudi Arabia', 1.450000, 222, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'World', 127851.440000, 29574700, '040221', 'World total');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'New Zealand', 79678.670000, 19470000, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Uruguay', 15701.720000, 3079580, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Germany', 11317.510000, 2592450, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Ireland', 10527.220000, 2183810, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Netherlands', 4234.010000, 865886, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'China', 3133.790000, 697792, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Denmark', 1584.710000, 450135, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'France', 1205.670000, 173109, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'United Kingdom', 188.540000, 27780, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Argentina', 161.160000, 25720, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Belgium', 57.340000, 2850, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Italy', 28.150000, 1340, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Romania', 27.590000, 2546, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'Indonesia', 5.240000, 1648, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2023, 'United States', 0.120000, 3, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'World', 136483.940000, 38271400, '040221', 'World total');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'New Zealand', 58401.160000, 15870700, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Germany', 28552.270000, 9493890, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Uruguay', 13283.790000, 3124890, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Netherlands', 11302.210000, 2114840, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Ireland', 8296.300000, 2394780, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'France', 7146.330000, 1898500, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'China', 6562.720000, 2150560, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Denmark', 1510.340000, 615432, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Poland', 854.670000, 457200, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Belgium', 252.740000, 77318, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Argentina', 234.560000, 51030, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Spain', 69.720000, 14304, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Italy', 9.000000, 2384, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'United Kingdom', 4.440000, 2237, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Romania', 2.830000, 3232, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2024, 'Niger', 0.860000, 40, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'World', 209870.920000, 57741500, '040221', 'World total');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'New Zealand', 131840.530000, 31823400, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'China', 31692.250000, 10560000, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Germany', 14366.160000, 4482610, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Ireland', 11999.140000, 3685840, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Uruguay', 10107.260000, 2508200, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'France', 2661.210000, 1145450, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Hong Kong, China', 2556.600000, 1844850, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Netherlands', 1257.600000, 326357, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Denmark', 1247.780000, 413577, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Singapore', 778.700000, 258470, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'United Kingdom', 532.580000, 201511, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Poland', 351.620000, 203200, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Belgium', 323.920000, 225267, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Lithuania', 144.650000, 55370, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Cote d''Ivoire', 5.030000, 444, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Turkey', 3.300000, 5000, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Italy', 1.470000, 633, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Romania', 1.050000, 1266, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Mauritius', 0.040000, 3, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Australia', 0.010000, 1, '040221', 'Partner');
INSERT INTO raw_imports (year, partner, trade_value_usd_thousands, quantity_kg, hs_code, record_type) VALUES (2025, 'Canada', 0.000000, 10, '040221', 'Partner');

-- 1. National import trend: one row per year, using World control totals.
CREATE VIEW v_world_import_trends AS
WITH annual AS (
    SELECT
        year,
        trade_value_usd_thousands * 1000.0 AS import_value_usd,
        quantity_kg / 1000.0 AS import_volume_tonnes,
        CASE WHEN quantity_kg > 0
             THEN trade_value_usd_thousands * 1000.0 / quantity_kg
             ELSE NULL END AS unit_value_usd_per_kg
    FROM raw_imports
    WHERE record_type = 'World total'
)
SELECT
    year,
    ROUND(import_value_usd, 2) AS import_value_usd,
    ROUND(import_volume_tonnes, 2) AS import_volume_tonnes,
    ROUND(unit_value_usd_per_kg, 4) AS unit_value_usd_per_kg,
    ROUND(
        100.0 * (import_value_usd - LAG(import_value_usd) OVER (ORDER BY year))
        / NULLIF(LAG(import_value_usd) OVER (ORDER BY year), 0), 2
    ) AS import_value_yoy_pct,
    ROUND(
        100.0 * (import_volume_tonnes - LAG(import_volume_tonnes) OVER (ORDER BY year))
        / NULLIF(LAG(import_volume_tonnes) OVER (ORDER BY year), 0), 2
    ) AS import_volume_yoy_pct
FROM annual;

-- 2. Partner-level sourcing profile and unit values.
-- Share denominator is the annual World control total, not the sum of partner rows.
CREATE VIEW v_partner_sourcing AS
SELECT
    p.year,
    p.partner,
    ROUND(p.trade_value_usd_thousands * 1000.0, 2) AS import_value_usd,
    ROUND(p.quantity_kg / 1000.0, 3) AS import_volume_tonnes,
    ROUND(
        100.0 * p.trade_value_usd_thousands
        / NULLIF(w.trade_value_usd_thousands, 0), 2
    ) AS share_of_nigeria_import_value_pct,
    ROUND(
        p.trade_value_usd_thousands * 1000.0 / NULLIF(p.quantity_kg, 0), 4
    ) AS unit_value_usd_per_kg
FROM raw_imports p
JOIN raw_imports w
  ON w.year = p.year AND w.record_type = 'World total'
WHERE p.record_type = 'Partner';

-- 3. Country ranking within each year.
CREATE VIEW v_country_ranking AS
SELECT
    year,
    partner,
    import_value_usd,
    import_volume_tonnes,
    share_of_nigeria_import_value_pct,
    unit_value_usd_per_kg,
    RANK() OVER (PARTITION BY year ORDER BY import_value_usd DESC) AS value_rank
FROM v_partner_sourcing;

-- 4. Top-three country concentration by year.
CREATE VIEW v_sourcing_concentration AS
WITH ranked AS (
    SELECT
        year,
        partner,
        import_value_usd,
        share_of_nigeria_import_value_pct,
        ROW_NUMBER() OVER (PARTITION BY year ORDER BY import_value_usd DESC) AS rn
    FROM v_partner_sourcing
)
SELECT
    year,
    ROUND(SUM(CASE WHEN rn <= 3 THEN share_of_nigeria_import_value_pct ELSE 0 END), 2)
        AS top_three_value_share_pct,
    MAX(CASE WHEN rn = 1 THEN partner END) AS largest_origin,
    MAX(CASE WHEN rn = 1 THEN share_of_nigeria_import_value_pct END)
        AS largest_origin_share_pct
FROM ranked
GROUP BY year;

-- 5. Illustrative 20% disruption to 2025 New Zealand supply.
-- Assumption: 20% of NZ-reported 2025 volume/value is disrupted; no substitution is assumed.
-- This is a sensitivity scenario, NOT a forecast or a statement about an actual disruption.
CREATE VIEW v_nz_disruption_scenario_2025 AS
WITH nz AS (
    SELECT
        trade_value_usd_thousands * 1000.0 AS nz_import_value_usd,
        quantity_kg / 1000.0 AS nz_import_volume_tonnes
    FROM raw_imports
    WHERE year = 2025 AND partner = 'New Zealand' AND record_type = 'Partner'
),
world AS (
    SELECT
        trade_value_usd_thousands * 1000.0 AS total_import_value_usd,
        quantity_kg / 1000.0 AS total_import_volume_tonnes
    FROM raw_imports
    WHERE year = 2025 AND record_type = 'World total'
),
assumption AS (SELECT 0.20 AS disruption_pct)
SELECT
    disruption_pct,
    ROUND(nz_import_volume_tonnes, 2) AS nz_baseline_volume_tonnes,
    ROUND(nz_import_value_usd, 2) AS nz_baseline_value_usd,
    ROUND(nz_import_volume_tonnes * disruption_pct, 2) AS volume_affected_tonnes,
    ROUND(nz_import_value_usd * disruption_pct, 2) AS value_exposed_usd,
    ROUND(100.0 * nz_import_volume_tonnes / total_import_volume_tonnes, 2)
        AS nz_share_of_total_volume_pct,
    ROUND(100.0 * (nz_import_volume_tonnes * disruption_pct) / total_import_volume_tonnes, 2)
        AS affected_share_of_total_volume_pct
FROM nz CROSS JOIN world CROSS JOIN assumption;

-- Suggested analyst queries:
-- A. Annual national trend:
-- SELECT * FROM v_world_import_trends ORDER BY year;
--
-- B. Top five sourcing countries in 2025:
-- SELECT * FROM v_country_ranking WHERE year = 2025 ORDER BY value_rank LIMIT 5;
--
-- C. Country sourcing profile across all years:
-- SELECT * FROM v_partner_sourcing ORDER BY year, import_value_usd DESC;
--
-- D. Sourcing concentration trend:
-- SELECT * FROM v_sourcing_concentration ORDER BY year;
--
-- E. 2025 New Zealand disruption scenario:
-- SELECT * FROM v_nz_disruption_scenario_2025;
--
-- F. Highest unit-value origin by year:
-- SELECT year, partner, unit_value_usd_per_kg
-- FROM (
--   SELECT *, ROW_NUMBER() OVER (PARTITION BY year ORDER BY unit_value_usd_per_kg DESC) AS rn
--   FROM v_partner_sourcing
--   WHERE import_volume_tonnes > 0
-- ) WHERE rn = 1;