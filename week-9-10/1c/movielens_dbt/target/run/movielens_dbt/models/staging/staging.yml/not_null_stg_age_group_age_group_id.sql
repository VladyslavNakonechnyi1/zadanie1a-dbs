
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select age_group_id
from "movielens"."public_silver"."stg_age_group"
where age_group_id is null



  
  
      
    ) dbt_internal_test