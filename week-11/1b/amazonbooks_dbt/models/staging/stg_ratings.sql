-- Zdrojový súbor nemá ID hodnotenia, preto sa generuje náhradný kľúč
SELECT ROW_NUMBER() OVER (ORDER BY datetime, userid, isbn)::INT AS rating_id,
       TRIM(userid)::INT                                          AS user_id,
       TRIM(isbn)                                                 AS isbn,
       TRIM(rating)::SMALLINT                                     AS rating,
       TRIM(datetime)::TIMESTAMP                                  AS rated_at
FROM {{ source('bronze', 'ratings') }}
