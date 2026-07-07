import pandas as pd
import json
from sqlalchemy import create_engine

# FILE 1
departments = pd.read_csv(
    "raw-department.txt",
    delimiter="-"
)

# FILE 2
df_json1 = pd.read_json(
    "raw-department-budget.txt",
    lines=True
)

# FILE 3
with open("raw-department-budget2.txt", "r") as f:
    data = json.load(f)

df_json2 = pd.DataFrame({
    "sub_dep_id": data["sub_dep_id"].values(),
    "sub_dep_name": data["sub_dep_name"].values(),
    "department_id": data["department_id"].values(),
    "budget": data["budget"].values()
})

# UNION
sub_departments = pd.concat(
    [df_json1, df_json2],
    ignore_index=True
)

# SUM BUDGETS
department_budget = (
    sub_departments
    .groupby("department_id", as_index=False)
    ["budget"]
    .sum()
)

# JOIN
department_budget = department_budget.merge(
    departments,
    on="department_id",
    how="left"
)

department_budget = department_budget[
    ["department_id", "department_name", "budget"]
]

print(department_budget)

from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://postgres:December2012@localhost:5432/chinook"
)

department_budget.to_sql(
    "department_budget",
    engine,
    schema="stg",
    if_exists="replace",
    index=False
)

print("Data loaded successfully!")
