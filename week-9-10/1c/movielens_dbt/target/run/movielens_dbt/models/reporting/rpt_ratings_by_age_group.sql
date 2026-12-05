
  create view "movielens"."public_reporting"."rpt_ratings_by_age_group__dbt_tmp"
    
    
  as (
    SELECT
    u.age_group,
    COUNT(*)                    AS rating_count,
    ROUND(AVG(f.rating), 2)     AS avg_rating,
    COUNT(DISTINCT f.user_id)   AS active_users
FROM "movielens"."public_gold"."fact_rating" AS f
INNER JOIN "movielens"."public_gold"."dim_user" AS u ON u.user_id = f.user_id
GROUP BY u.age_group
  );