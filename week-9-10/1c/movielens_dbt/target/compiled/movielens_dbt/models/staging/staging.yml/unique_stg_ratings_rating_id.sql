
    
    

select
    rating_id as unique_field,
    count(*) as n_records

from "movielens"."public_silver"."stg_ratings"
where rating_id is not null
group by rating_id
having count(*) > 1


