
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select age as from_field
    from "movielens"."public_silver"."stg_users"
    where age is not null
),

parent as (
    select age_group_id as to_field
    from "movielens"."public_silver"."stg_age_group"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test