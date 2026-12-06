
    
    

with child as (
    select occupation_id as from_field
    from "movielens"."public_silver"."stg_users"
    where occupation_id is not null
),

parent as (
    select occupation_id as to_field
    from "movielens"."public_silver"."stg_occupations"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


