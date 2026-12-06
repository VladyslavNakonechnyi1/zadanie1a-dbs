SELECT userid::INT            AS user_id,
       TRIM(fname)            AS first_name,
       TRIM(lname)            AS last_name,
       age::INT               AS age,
       TRIM(gender)           AS gender,
       occupationid::INT      AS occupation_id,
       educationid::INT       AS education_id
FROM {{ source('bronze', 'users') }}
