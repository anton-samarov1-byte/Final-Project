import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine
##1 Top 5 Artists by Albums
engine = create_engine(
    "postgresql+psycopg2://postgres:December2012@localhost:5432/chinook"
)

query = """
SELECT
    ar.name,
    COUNT(a.albumid) AS albums_count
FROM artist ar
JOIN album a
    ON ar.artistid = a.artistid
GROUP BY ar.name
ORDER BY albums_count DESC
LIMIT 5
"""

df = pd.read_sql(query, engine)

plt.figure(figsize=(8,5))
plt.bar(df["name"], df["albums_count"])
plt.title("Top 5 Artists by Albums")
plt.xticks(rotation=45)
plt.show()


##2 - Top 5 Artists by Tracks
query = """
SELECT
    ar.name,
    COUNT(t.trackid) AS tracks_count
FROM artist ar
JOIN album a
    ON ar.artistid = a.artistid
JOIN track t
    ON a.albumid = t.albumid
GROUP BY ar.name
ORDER BY tracks_count DESC
LIMIT 5
"""

df = pd.read_sql(query, engine)

plt.figure(figsize=(8,5))
plt.bar(df["name"], df["tracks_count"])
plt.title("Top 5 Artists by Tracks")
plt.xticks(rotation=45)
plt.show()


##3 -Top 5 Genres
query = """
SELECT
    g.name,
    COUNT(t.trackid) AS tracks_count
FROM genre g
JOIN track t
    ON g.genreid = t.genreid
GROUP BY g.name
ORDER BY tracks_count DESC
LIMIT 5
"""

df = pd.read_sql(query, engine)

plt.figure(figsize=(8,5))
plt.bar(df["name"], df["tracks_count"])
plt.title("Top 5 Genres")
plt.xticks(rotation=45)
plt.show()

##4 - Top 5 Customers by Revenue
query = """
SELECT
    c.firstname || ' ' || c.lastname AS customer_name,
    SUM(i.total) AS revenue_usd
FROM customer c
JOIN invoice i
    ON c.customerid = i.customerid
GROUP BY customer_name
ORDER BY revenue_usd DESC
LIMIT 5
"""

df = pd.read_sql(query, engine)

usd_to_ils = 3.6
df["revenue_ils"] = df["revenue_usd"] * usd_to_ils

print(df)


##5 - Sales by Month
query = """
SELECT
    DATE_TRUNC('month', invoicedate) AS month,
    SUM(total) AS sales
FROM invoice
GROUP BY month
ORDER BY month
"""

df = pd.read_sql(query, engine)

plt.figure(figsize=(10,5))
plt.plot(df["month"], df["sales"])
plt.title("Sales by Month")
plt.show()

##6 - Correlation Track Length vs Sales
query = """
SELECT
    t.milliseconds,
    SUM(il.quantity) AS sales_count
FROM track t
JOIN invoiceline il
    ON t.trackid = il.trackid
GROUP BY t.trackid, t.milliseconds
"""

df = pd.read_sql(query, engine)

print(
    "Correlation:",
    df["milliseconds"].corr(df["sales_count"])
)


