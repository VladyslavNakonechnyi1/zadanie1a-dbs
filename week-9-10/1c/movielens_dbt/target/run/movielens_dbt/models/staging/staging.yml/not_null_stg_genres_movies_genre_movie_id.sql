
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select genre_movie_id
from "movielens"."public_silver"."stg_genres_movies"
where genre_movie_id is null



  
  
      
    ) dbt_internal_test