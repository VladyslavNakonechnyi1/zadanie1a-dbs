SELECT
    p.category_name,
    COUNT(DISTINCT f.order_id)          AS order_count,
    SUM(f.quantity)                     AS total_quantity,
    ROUND(SUM(f.total_amount), 2)       AS total_revenue
FROM {{ ref('fact_sales') }} AS f
INNER JOIN {{ ref('dim_product') }} AS p ON p.product_key = f.product_key
GROUP BY p.category_name
