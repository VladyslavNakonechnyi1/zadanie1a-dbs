
  create view "movielens"."public_silver"."stg_occupations__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT  AS occupation_id,
    TRIM(name)     AS occupation_name
FROM "movielens"."bronze"."occupations"
  );