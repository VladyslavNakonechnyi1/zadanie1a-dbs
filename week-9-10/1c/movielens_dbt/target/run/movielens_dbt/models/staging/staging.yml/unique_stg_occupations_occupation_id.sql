
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    occupation_id as unique_field,
    count(*) as n_records

from "movielens"."public_silver"."stg_occupations"
where occupation_id is not null
group by occupation_id
having count(*) > 1



  
  
      
    ) dbt_internal_test