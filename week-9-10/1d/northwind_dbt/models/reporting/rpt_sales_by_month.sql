SELECT
    MAKE_DATE(d.year, d.month, 1)       AS sales_month,
    COUNT(DISTINCT f.order_id)          AS order_count,
    SUM(f.quantity)                     AS total_quantity,
    ROUND(SUM(f.total_amount), 2)       AS total_revenue
FROM {{ ref('fact_sales') }} AS f
INNER JOIN {{ ref('dim_date') }} AS d ON d.date_key = f.date_key
GROUP BY d.year, d.month
