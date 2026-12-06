-- SCD Type 1 dimenzia: zmeny sa prepisujú, história sa neuchováva
SELECT
    ROW_NUMBER() OVER (ORDER BY isbn)::INT AS book_key,
    isbn,
    title,
    author,
    release_year,
    publisher
FROM {{ ref('stg_books') }}
