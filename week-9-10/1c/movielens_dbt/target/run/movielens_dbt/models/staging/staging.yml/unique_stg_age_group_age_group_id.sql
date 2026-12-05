
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    age_group_id as unique_field,
    count(*) as n_records

from "movielens"."public_silver"."stg_age_group"
where age_group_id is not null
group by age_group_id
having count(*) > 1



  
  
      
    ) dbt_internal_test