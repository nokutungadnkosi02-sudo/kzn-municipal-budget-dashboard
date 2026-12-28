-- Builds the star schema from the staging table (run once, in SQLite)

CREATE TABLE dim_municipality AS
SELECT DISTINCT demarcation_code, demarcation_label AS municipality
FROM stg_incexp;

CREATE TABLE dim_item AS
SELECT DISTINCT item_code, item_label,
  CASE WHEN item_code BETWEEN 300 AND 2800 THEN 'Revenue'
       WHEN item_code BETWEEN 3100 AND 4300 THEN 'Expenditure'
       ELSE 'Other' END AS item_type
FROM stg_incexp;

CREATE TABLE fact_incexp AS
SELECT demarcation_code, item_code,
       amount_type_code AS amount_type, amount
FROM stg_incexp;

-- Check: expect AUDA = 259 rows and ORGB = 223 rows
SELECT amount_type, COUNT(*) FROM fact_incexp GROUP BY amount_type;
