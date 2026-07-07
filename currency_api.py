import requests
import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://postgres:December2012@localhost:5432/chinook"
)

response = requests.get(
    "https://open.er-api.com/v6/latest/USD"
)

data = response.json()

rate = data["rates"]["ILS"]

currency_df = pd.DataFrame([
    {
        "rate_date": pd.Timestamp.today().date(),
        "usd_ils_rate": rate
    }
])

print(currency_df)

currency_df.to_sql(
    "currency_rates",
    engine,
    schema="stg",
    if_exists="replace",
    index=False
)

print("Loaded successfully")
