
    
    

select
    full_date as unique_field,
    count(*) as n_records

from "movielens"."public_gold"."dim_date"
where full_date is not null
group by full_date
having count(*) > 1


