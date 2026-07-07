import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://postgres:December2012@localhost:5432/chinook"
)

customer_id = 11

query = f"""
WITH favorite_genres AS (
    SELECT
        g.genreid,
        g.name AS genre_name,
        COUNT(*) AS purchases
    FROM invoice i
    JOIN invoiceline il
        ON i.invoiceid = il.invoiceid
    JOIN track t
        ON il.trackid = t.trackid
    JOIN genre g
        ON t.genreid = g.genreid
    WHERE i.customerid = {customer_id}
    GROUP BY g.genreid, g.name
    ORDER BY purchases DESC
    LIMIT 2
),

purchased_tracks AS (
    SELECT DISTINCT il.trackid
    FROM invoice i
    JOIN invoiceline il
        ON i.invoiceid = il.invoiceid
    WHERE i.customerid = {customer_id}
),

popular_tracks AS (
    SELECT
        t.trackid,
        t.name AS track_name,
        g.genreid,
        g.name AS genre_name,
        COUNT(il.invoicelineid) AS sales_count
    FROM track t
    JOIN genre g
        ON t.genreid = g.genreid
    LEFT JOIN invoiceline il
        ON t.trackid = il.trackid
    GROUP BY
        t.trackid,
        t.name,
        g.genreid,
        g.name
)

SELECT *
FROM (
    SELECT
        pt.track_name,
        pt.genre_name,
        pt.sales_count,
        ROW_NUMBER() OVER (
            PARTITION BY pt.genreid
            ORDER BY pt.sales_count DESC
        ) AS rn
    FROM popular_tracks pt
    JOIN favorite_genres fg
        ON pt.genreid = fg.genreid
    WHERE pt.trackid NOT IN (
        SELECT trackid
        FROM purchased_tracks
    )
) x
WHERE rn <= 3;
"""

df = pd.read_sql(query, engine)

print(df)
