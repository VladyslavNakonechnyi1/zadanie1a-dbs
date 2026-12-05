
  
    

  create  table "movielens"."public_gold"."dim_user__dbt_tmp"
  
  
    as
  
  (
    SELECT
    u.user_id,
    u.gender,
    u.zip_code,
    COALESCE(a.age_group_name, 'unknown')   AS age_group,
    COALESCE(o.occupation_name, 'unknown')  AS occupation
FROM "movielens"."public_silver"."stg_users" AS u
LEFT JOIN "movielens"."public_silver"."stg_age_group"   AS a ON a.age_group_id   = u.age
LEFT JOIN "movielens"."public_silver"."stg_occupations" AS o ON o.occupation_id  = u.occupation_id
  );
  