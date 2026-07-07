WITH yearly_sales AS (
    SELECT
        e.employeeid,
        e.firstname,
        e.lastname,

        EXTRACT(YEAR FROM i.invoicedate) AS sales_year,

        COUNT(DISTINCT c.customerid)
            AS customers_count,

        SUM(i.total)
            AS total_sales

    FROM employee e

    JOIN customer c
        ON e.employeeid = c.supportrepid

    JOIN invoice i
        ON c.customerid = i.customerid

    GROUP BY
        e.employeeid,
        e.firstname,
        e.lastname,
        EXTRACT(YEAR FROM i.invoicedate)
)

SELECT
    employeeid,
    firstname,
    lastname,

    sales_year,

    customers_count,

    total_sales,

    ROUND(
        (
            total_sales
            -
            LAG(total_sales)
            OVER (
                PARTITION BY employeeid
                ORDER BY sales_year
            )
        )
        * 100.0
        /
        NULLIF(
            LAG(total_sales)
            OVER (
                PARTITION BY employeeid
                ORDER BY sales_year
            ),
            0
        ),
        2
    ) AS growth_percent

FROM yearly_sales
ORDER BY
    employeeid,
    sales_year;