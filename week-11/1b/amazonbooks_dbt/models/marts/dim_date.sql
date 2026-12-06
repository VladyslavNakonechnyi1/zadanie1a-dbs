SELECT
    TO_CHAR(gs.d, 'YYYYMMDD')::INT           AS date_key,
    gs.d::DATE                               AS full_date,
    EXTRACT(YEAR    FROM gs.d)::SMALLINT     AS year,
    EXTRACT(QUARTER FROM gs.d)::SMALLINT     AS quarter,
    EXTRACT(MONTH   FROM gs.d)::SMALLINT     AS month,
    TRIM(TO_CHAR(gs.d, 'Month'))             AS month_name,
    EXTRACT(DAY     FROM gs.d)::SMALLINT     AS day,
    EXTRACT(ISODOW  FROM gs.d)::SMALLINT     AS day_of_week,
    TRIM(TO_CHAR(gs.d, 'Day'))               AS day_name,
    EXTRACT(ISODOW FROM gs.d) IN (6, 7)      AS is_weekend
FROM GENERATE_SERIES(
    (SELECT MIN(rated_at)::DATE FROM {{ ref('stg_ratings') }}),
    (SELECT MAX(rated_at)::DATE FROM {{ ref('stg_ratings') }}),
    INTERVAL '1 day'
) AS gs(d)
