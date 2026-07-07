DROP TABLE IF EXISTS dwh.dim_customer;

CREATE TABLE dwh.dim_customer AS
SELECT
    customerid,

    INITCAP(firstname) AS firstname,
    INITCAP(lastname) AS lastname,

    company,
    address,
    city,
    state,
    country,
    postalcode,
    phone,
    fax,
    email,
    supportrepid,

    SPLIT_PART(email, '@', 2) AS email_domain

FROM customer;

SELECT *
FROM dwh.dim_customer
LIMIT 10;