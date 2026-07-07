CREATE SCHEMA IF NOT EXISTS stg;

CREATE TABLE stg.department_budget (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(12,2)
);