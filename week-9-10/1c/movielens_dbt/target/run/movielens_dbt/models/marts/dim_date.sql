
  
    

  create  table "movielens"."public_gold"."dim_date__dbt_tmp"
  
  
    as
  
  (
    SELECT
    TO_CHAR(gs.d, 'YYYYMMDD')::INT          AS date_key,
    gs.d::DATE                              AS full_date,
    EXTRACT(YEAR    FROM gs.d)::INT         AS year,
    EXTRACT(QUARTER FROM gs.d)::INT         AS quarter,
    EXTRACT(MONTH   FROM gs.d)::INT         AS month,
    TRIM(TO_CHAR(gs.d, 'Month'))            AS month_name,
    EXTRACT(WEEK    FROM gs.d)::INT         AS week,
    EXTRACT(DAY     FROM gs.d)::INT         AS day,
    EXTRACT(ISODOW  FROM gs.d)::INT         AS day_of_week,
    TRIM(TO_CHAR(gs.d, 'Day'))              AS day_name
FROM GENERATE_SERIES(
    (SELECT MIN(rated_at)::DATE FROM "movielens"."public_silver"."stg_ratings"),
    (SELECT MAX(rated_at)::DATE FROM "movielens"."public_silver"."stg_ratings"),
    INTERVAL '1 day'
) AS gs(d)
  );
  