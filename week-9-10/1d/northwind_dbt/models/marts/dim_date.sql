SELECT
    TO_CHAR(gs.d, 'YYYYMMDD')::INT          AS date_key,
    gs.d::DATE                              AS full_date,
    EXTRACT(YEAR    FROM gs.d)::SMALLINT    AS year,
    EXTRACT(QUARTER FROM gs.d)::SMALLINT    AS quarter,
    EXTRACT(MONTH   FROM gs.d)::SMALLINT    AS month,
    TRIM(TO_CHAR(gs.d, 'Month'))            AS month_name,
    EXTRACT(DAY     FROM gs.d)::SMALLINT    AS day,
    EXTRACT(ISODOW  FROM gs.d)::SMALLINT    AS day_of_week,
    TRIM(TO_CHAR(gs.d, 'Day'))              AS day_name
FROM GENERATE_SERIES(
    (SELECT MIN(order_date) FROM {{ ref('stg_orders') }}),
    (SELECT MAX(order_date) FROM {{ ref('stg_orders') }}),
    INTERVAL '1 day'
) AS gs(d)
