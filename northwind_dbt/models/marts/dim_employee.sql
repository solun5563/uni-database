SELECT
    employee_id AS employee_key,
    first_name,
    last_name
FROM {{ ref('stg_employees') }}
