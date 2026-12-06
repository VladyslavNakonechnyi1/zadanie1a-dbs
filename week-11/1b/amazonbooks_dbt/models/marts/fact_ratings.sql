-- Grain: jeden riadok = jedno hodnotenie knihy používateľom
-- Používateľ sa priraduje podľa platnosti verzie (SCD2) v čase hodnotenia
SELECT
    r.rating_id,
    u.user_key,
    b.book_key,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT                                   AS date_key,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT                                   AS time_key,
    r.rating
FROM {{ ref('stg_ratings') }} AS r
INNER JOIN {{ ref('dim_user') }} AS u
        ON u.user_id = r.user_id
       AND r.rated_at >= u.effective_from
       AND r.rated_at <  u.effective_to
INNER JOIN {{ ref('dim_book') }} AS b ON b.isbn = r.isbn
