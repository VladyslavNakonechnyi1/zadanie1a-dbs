
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select user_id
from "movielens"."public_gold"."fact_rating"
where user_id is null



  
  
      
    ) dbt_internal_test