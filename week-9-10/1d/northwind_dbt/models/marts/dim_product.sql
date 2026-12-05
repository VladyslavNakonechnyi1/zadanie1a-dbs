SELECT
    ROW_NUMBER() OVER (ORDER BY p.product_id)::INT AS product_key,
    p.product_id,
    p.product_name,
    p.unit,
    p.unit_price                AS list_price,
    c.category_name,
    c.description               AS category_description,
    s.supplier_name,
    s.city                      AS supplier_city,
    s.country                   AS supplier_country
FROM {{ ref('stg_products') }} AS p
LEFT JOIN {{ ref('stg_categories') }} AS c ON c.category_id = p.category_id
LEFT JOIN {{ ref('stg_suppliers') }}  AS s ON s.supplier_id = p.supplier_id
