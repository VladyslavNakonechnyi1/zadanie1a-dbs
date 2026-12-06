SELECT
    MAKE_DATE(d.year, d.month, 1)    AS rating_month,
    COUNT(*)                         AS rating_count,
    ROUND(AVG(f.rating), 2)          AS avg_rating
FROM {{ ref('fact_ratings') }} AS f
INNER JOIN {{ ref('dim_date') }} AS d ON d.date_key = f.date_key
GROUP BY d.year, d.month
