-- Grain: jeden riadok = jedna položka objednávky (order detail)
SELECT
    od.order_detail_id,
    od.order_id,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT          AS date_key,
    c.customer_key,
    p.product_key,
    e.employee_key,
    s.shipper_key,
    od.quantity,
    pr.unit_price,
    (od.quantity * pr.unit_price)::NUMERIC(12,2)    AS total_amount
FROM {{ ref('stg_order_details') }} AS od
INNER JOIN {{ ref('stg_orders') }}   AS o  ON o.order_id    = od.order_id
INNER JOIN {{ ref('stg_products') }} AS pr ON pr.product_id = od.product_id
INNER JOIN {{ ref('dim_customer') }} AS c  ON c.customer_id = o.customer_id
INNER JOIN {{ ref('dim_product') }}  AS p  ON p.product_id  = od.product_id
INNER JOIN {{ ref('dim_employee') }} AS e  ON e.employee_id = o.employee_id
INNER JOIN {{ ref('dim_shipper') }}  AS s  ON s.shipper_id  = o.shipper_id
