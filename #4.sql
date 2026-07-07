WITH customer_stats AS (
    SELECT
        country,
        COUNT(customerid) AS customer_count
    FROM customer
    GROUP BY country
),

country_grouped AS (
    SELECT
        CASE
            WHEN customer_count = 1
            THEN 'Other'
            ELSE country
        END AS country_group,
        country
    FROM customer_stats
)

SELECT
    cg.country_group,

    COUNT(DISTINCT c.customerid)
        AS customers,

    ROUND(
        COUNT(i.invoiceid)::numeric
        /
        COUNT(DISTINCT c.customerid),
        2
    ) AS avg_orders_per_customer,

    ROUND(
        SUM(i.total)
        /
        COUNT(DISTINCT c.customerid),
        2
    ) AS avg_revenue_per_customer

FROM customer c

JOIN country_grouped cg
    ON c.country = cg.country

LEFT JOIN invoice i
    ON c.customerid = i.customerid

GROUP BY cg.country_group
ORDER BY avg_revenue_per_customer DESC;