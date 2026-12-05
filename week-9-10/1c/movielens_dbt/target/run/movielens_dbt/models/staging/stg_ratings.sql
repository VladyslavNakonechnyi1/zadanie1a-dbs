
  create view "movielens"."public_silver"."stg_ratings__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT            AS rating_id,
    TRIM(user_id)::INT       AS user_id,
    TRIM(movie_id)::INT      AS movie_id,
    TRIM(rating)::SMALLINT   AS rating,
    TRIM(rated_at)::TIMESTAMP AS rated_at
FROM "movielens"."bronze"."ratings"
  );