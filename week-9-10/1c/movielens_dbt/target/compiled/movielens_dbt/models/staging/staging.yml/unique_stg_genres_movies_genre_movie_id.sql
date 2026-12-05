
    
    

select
    genre_movie_id as unique_field,
    count(*) as n_records

from "movielens"."public_silver"."stg_genres_movies"
where genre_movie_id is not null
group by genre_movie_id
having count(*) > 1


