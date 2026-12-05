
  
    

  create  table "movielens"."public_gold"."fact_rating__dbt_tmp"
  
  
    as
  
  (
    SELECT
    r.rating_id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT  AS date_key,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT  AS time_key,
    r.rating
FROM "movielens"."public_silver"."stg_ratings" AS r
INNER JOIN "movielens"."public_gold"."dim_user"  AS u ON u.user_id  = r.user_id
INNER JOIN "movielens"."public_gold"."dim_movie" AS m ON m.movie_id = r.movie_id
  );
  