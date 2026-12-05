
    
    

select
    occupation_id as unique_field,
    count(*) as n_records

from "movielens"."public_silver"."stg_occupations"
where occupation_id is not null
group by occupation_id
having count(*) > 1


