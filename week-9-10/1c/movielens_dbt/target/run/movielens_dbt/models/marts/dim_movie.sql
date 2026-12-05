
  
    

  create  table "movielens"."public_gold"."dim_movie__dbt_tmp"
  
  
    as
  
  (
    SELECT
    m.movie_id,
    m.title,
    m.release_year,
    COALESCE(STRING_AGG(g.genre_name, ', ' ORDER BY g.genre_name), 'unknown') AS genres
FROM "movielens"."public_silver"."stg_movies" AS m
LEFT JOIN "movielens"."public_silver"."stg_genres_movies" AS gm ON gm.movie_id = m.movie_id
LEFT JOIN "movielens"."public_silver"."stg_genres"        AS g  ON g.genre_id  = gm.genre_id
GROUP BY m.movie_id, m.title, m.release_year
  );
  