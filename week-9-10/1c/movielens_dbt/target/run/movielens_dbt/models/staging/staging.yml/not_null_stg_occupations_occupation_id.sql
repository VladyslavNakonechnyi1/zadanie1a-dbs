
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select occupation_id
from "movielens"."public_silver"."stg_occupations"
where occupation_id is null



  
  
      
    ) dbt_internal_test