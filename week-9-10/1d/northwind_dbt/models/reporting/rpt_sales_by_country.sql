SELECT
    c.country,
    COUNT(DISTINCT f.order_id)          AS order_count,
    COUNT(DISTINCT f.customer_key)      AS customer_count,
    ROUND(SUM(f.total_amount), 2)       AS total_revenue
FROM {{ ref('fact_sales') }} AS f
INNER JOIN {{ ref('dim_customer') }} AS c ON c.customer_key = f.customer_key
GROUP BY c.country
