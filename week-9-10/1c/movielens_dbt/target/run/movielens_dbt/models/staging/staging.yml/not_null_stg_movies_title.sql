
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select title
from "movielens"."public_silver"."stg_movies"
where title is null



  
  
      
    ) dbt_internal_test