DROP TABLE IF EXISTS dwh.dim_employee;

CREATE TABLE dwh.dim_employee AS
SELECT
    e.*,

    db.department_name,
    db.budget,

    EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hiredate))
        AS years_employed,

    SPLIT_PART(e.email, '@', 2)
        AS email_domain,

    CASE
        WHEN e.employeeid IN (
            SELECT DISTINCT reportsto
            FROM employee
            WHERE reportsto IS NOT NULL
        )
        THEN 1
        ELSE 0
    END AS manager_is

FROM employee e
LEFT JOIN stg.department_budget db
    ON e.departmentid = db.department_id;


SELECT
    employeeid,
    firstname,
    lastname,
    department_name,
    budget,
    years_employed,
    email_domain,
    manager_is
FROM dwh.dim_employee;