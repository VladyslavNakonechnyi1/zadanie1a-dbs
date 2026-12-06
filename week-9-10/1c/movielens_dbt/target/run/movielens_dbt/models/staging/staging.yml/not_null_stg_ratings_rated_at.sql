
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select rated_at
from "movielens"."public_silver"."stg_ratings"
where rated_at is null



  
  
      
    ) dbt_internal_test