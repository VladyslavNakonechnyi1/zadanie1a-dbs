SELECT
    u.occupation,
    COUNT(*)                         AS rating_count,
    ROUND(AVG(f.rating), 2)          AS avg_rating
FROM {{ ref('fact_ratings') }} AS f
INNER JOIN {{ ref('dim_user') }} AS u ON u.user_key = f.user_key
GROUP BY u.occupation
