SELECT
    CASE
        WHEN u.age < 25 THEN '18-24'
        WHEN u.age < 35 THEN '25-34'
        WHEN u.age < 45 THEN '35-44'
        WHEN u.age < 55 THEN '45-54'
        WHEN u.age < 65 THEN '55-64'
        ELSE '65+'
    END                              AS age_group,
    COUNT(*)                         AS rating_count,
    ROUND(AVG(f.rating), 2)          AS avg_rating
FROM {{ ref('fact_ratings') }} AS f
INNER JOIN {{ ref('dim_user') }} AS u ON u.user_key = f.user_key
GROUP BY 1
