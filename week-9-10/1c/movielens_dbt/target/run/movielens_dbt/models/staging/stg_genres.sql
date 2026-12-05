
  create view "movielens"."public_silver"."stg_genres__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT  AS genre_id,
    TRIM(name)     AS genre_name
FROM "movielens"."bronze"."genres"
  );