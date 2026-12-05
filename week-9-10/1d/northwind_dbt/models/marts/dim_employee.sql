SELECT
    ROW_NUMBER() OVER (ORDER BY employee_id)::INT AS employee_key,
    employee_id,
    last_name,
    first_name
FROM {{ ref('stg_employees') }}
