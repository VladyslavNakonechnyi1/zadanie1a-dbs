
  create view "movielens"."public_reporting"."rpt_movie_ratings__dbt_tmp"
    
    
  as (
    SELECT
    m.movie_id,
    m.title,
    m.release_year,
    m.genres,
    COUNT(*)                 AS rating_count,
    ROUND(AVG(f.rating), 2)  AS avg_rating
FROM "movielens"."public_gold"."fact_rating" AS f
INNER JOIN "movielens"."public_gold"."dim_movie" AS m ON m.movie_id = f.movie_id
GROUP BY m.movie_id, m.title, m.release_year, m.genres
HAVING COUNT(*) >= 50
  );