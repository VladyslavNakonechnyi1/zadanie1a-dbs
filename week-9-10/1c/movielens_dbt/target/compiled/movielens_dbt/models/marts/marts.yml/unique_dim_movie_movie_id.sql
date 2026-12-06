
    
    

select
    movie_id as unique_field,
    count(*) as n_records

from "movielens"."public_gold"."dim_movie"
where movie_id is not null
group by movie_id
having count(*) > 1


