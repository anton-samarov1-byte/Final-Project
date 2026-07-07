DROP TABLE IF EXISTS dwh.dim_currency;

CREATE TABLE dwh.dim_currency AS
SELECT
    rate_date,
    usd_ils_rate
FROM stg.currency_rates;


SELECT *
FROM dwh.dim_currency
LIMIT 20;