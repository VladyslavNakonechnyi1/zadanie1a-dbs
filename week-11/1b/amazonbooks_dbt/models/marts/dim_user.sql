-- SCD Type 2 dimenzia: jeden riadok = jedna verzia používateľa
-- (prvá verzia platí od 1900-01-01, aby sa dala priradiť aj k starším hodnoteniam)
SELECT
    ROW_NUMBER() OVER (ORDER BY s.user_id, s.dbt_valid_from)::INT AS user_key,
    s.user_id,
    s.first_name,
    s.last_name,
    s.age,
    s.gender,
    o.occupation_name                                             AS occupation,
    e.education_name                                              AS education_level,
    CASE WHEN s.dbt_valid_from = MIN(s.dbt_valid_from) OVER (PARTITION BY s.user_id)
         THEN TIMESTAMP '1900-01-01 00:00:00'
         ELSE s.dbt_valid_from END                                AS effective_from,
    COALESCE(s.dbt_valid_to, TIMESTAMP '9999-12-31 00:00:00')     AS effective_to,
    (s.dbt_valid_to IS NULL)                                      AS is_current
FROM {{ ref('snap_users') }} AS s
LEFT JOIN {{ ref('stg_occupations') }}     AS o ON o.occupation_id = s.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} AS e ON e.education_id  = s.education_id
