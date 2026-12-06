
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select rating
from "movielens"."public_gold"."fact_rating"
where rating is null



  
  
      
    ) dbt_internal_test