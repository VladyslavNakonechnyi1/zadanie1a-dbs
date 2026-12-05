
  create view "movielens"."public_reporting"."rpt_ratings_by_month__dbt_tmp"
    
    
  as (
    SELECT
    DATE_TRUNC('month', d.full_date)::DATE  AS rating_month,
    COUNT(*)                                AS rating_count,
    ROUND(AVG(f.rating), 2)                 AS avg_rating,
    COUNT(DISTINCT f.user_id)               AS active_users
FROM "movielens"."public_gold"."fact_rating" AS f
INNER JOIN "movielens"."public_gold"."dim_date" AS d ON d.date_key = f.date_key
GROUP BY DATE_TRUNC('month', d.full_date)
  );