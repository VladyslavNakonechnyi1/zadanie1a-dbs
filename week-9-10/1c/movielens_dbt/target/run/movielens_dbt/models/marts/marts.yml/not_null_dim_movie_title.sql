
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select title
from "movielens"."public_gold"."dim_movie"
where title is null



  
  
      
    ) dbt_internal_test