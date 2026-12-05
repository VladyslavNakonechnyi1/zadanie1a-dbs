SELECT
    m.movie_id,
    m.title,
    m.release_year,
    m.genres,
    COUNT(*)                 AS rating_count,
    ROUND(AVG(f.rating), 2)  AS avg_rating
FROM {{ ref('fact_rating') }} AS f
INNER JOIN {{ ref('dim_movie') }} AS m ON m.movie_id = f.movie_id
GROUP BY m.movie_id, m.title, m.release_year, m.genres
HAVING COUNT(*) >= 50
