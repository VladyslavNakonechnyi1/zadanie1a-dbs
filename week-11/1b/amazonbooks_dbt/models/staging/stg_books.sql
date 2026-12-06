-- Čistenie: odstránenie duplicít podľa ISBN, nevalidné roky vydania (0, > 2026) -> NULL
WITH cleaned AS (
    SELECT TRIM(isbn)                       AS isbn,
           NULLIF(TRIM(title), '')          AS title,
           NULLIF(TRIM(author), '')         AS author,
           CASE WHEN TRIM(year)::INT BETWEEN 1000 AND 2026
                THEN TRIM(year)::INT END    AS release_year,
           NULLIF(TRIM(publisher), '')      AS publisher
    FROM {{ source('bronze', 'books') }}
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY isbn
                              ORDER BY title, author, release_year DESC, publisher) AS rn
    FROM cleaned
)
SELECT isbn, title, author, release_year, publisher
FROM ranked
WHERE rn = 1
