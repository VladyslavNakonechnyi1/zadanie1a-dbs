\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_key    INT         NOT NULL PRIMARY KEY,
    full_date   DATE        NOT NULL,
    year        SMALLINT    NOT NULL,
    quarter     SMALLINT    NOT NULL,
    month       SMALLINT    NOT NULL,
    month_name  VARCHAR(20) NOT NULL,
    day         SMALLINT    NOT NULL,
    day_of_week SMALLINT    NOT NULL,
    day_name    VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_customer (
    customer_key  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id   INT NOT NULL UNIQUE,
    customer_name VARCHAR(100) NOT NULL,
    contact_name  VARCHAR(100),
    address       VARCHAR(150),
    city          VARCHAR(50),
    postal_code   VARCHAR(20),
    country       VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS gold.dim_product (
    product_key          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id           INT NOT NULL UNIQUE,
    product_name         VARCHAR(100) NOT NULL,
    unit                 VARCHAR(50),
    list_price           NUMERIC(10,2),
    category_name        VARCHAR(50),
    category_description VARCHAR(100),
    supplier_name        VARCHAR(100),
    supplier_city        VARCHAR(50),
    supplier_country     VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS gold.dim_employee (
    employee_key INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id  INT NOT NULL UNIQUE,
    last_name    VARCHAR(50) NOT NULL,
    first_name   VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_shipper (
    shipper_key  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipper_id   INT NOT NULL UNIQUE,
    shipper_name VARCHAR(50) NOT NULL,
    phone        VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS gold.fact_sales (
    order_detail_id INT NOT NULL PRIMARY KEY,
    order_id        INT NOT NULL,
    date_key        INT NOT NULL REFERENCES gold.dim_date (date_key),
    customer_key    INT NOT NULL REFERENCES gold.dim_customer (customer_key),
    product_key     INT NOT NULL REFERENCES gold.dim_product (product_key),
    employee_key    INT NOT NULL REFERENCES gold.dim_employee (employee_key),
    shipper_key     INT NOT NULL REFERENCES gold.dim_shipper (shipper_key),
    quantity        INT NOT NULL,
    unit_price      NUMERIC(10,2) NOT NULL,
    total_amount    NUMERIC(12,2) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_fact_sales_date     ON gold.fact_sales (date_key);
CREATE INDEX IF NOT EXISTS idx_fact_sales_customer ON gold.fact_sales (customer_key);
CREATE INDEX IF NOT EXISTS idx_fact_sales_product  ON gold.fact_sales (product_key);
CREATE INDEX IF NOT EXISTS idx_fact_sales_employee ON gold.fact_sales (employee_key);
CREATE INDEX IF NOT EXISTS idx_fact_sales_shipper  ON gold.fact_sales (shipper_key);

BEGIN;

TRUNCATE gold.fact_sales, gold.dim_date, gold.dim_customer, gold.dim_product,
         gold.dim_employee, gold.dim_shipper RESTART IDENTITY;

INSERT INTO gold.dim_date
    SELECT to_char(g.d, 'YYYYMMDD')::INT,
           g.d::DATE,
           EXTRACT(YEAR    FROM g.d)::SMALLINT,
           EXTRACT(QUARTER FROM g.d)::SMALLINT,
           EXTRACT(MONTH   FROM g.d)::SMALLINT,
           trim(to_char(g.d, 'Month')),
           EXTRACT(DAY     FROM g.d)::SMALLINT,
           EXTRACT(ISODOW  FROM g.d)::SMALLINT,
           trim(to_char(g.d, 'Day'))
    FROM generate_series(
             (SELECT MIN(order_date) FROM silver.stg_orders)::TIMESTAMP,
             (SELECT MAX(order_date) FROM silver.stg_orders)::TIMESTAMP,
             INTERVAL '1 day') AS g(d);

INSERT INTO gold.dim_customer (customer_id, customer_name, contact_name, address, city, postal_code, country)
    SELECT customer_id, customer_name, contact_name, address, city, postal_code, country
    FROM silver.stg_customers
    ORDER BY customer_id;

INSERT INTO gold.dim_employee (employee_id, last_name, first_name)
    SELECT employee_id, last_name, first_name
    FROM silver.stg_employees
    ORDER BY employee_id;

INSERT INTO gold.dim_shipper (shipper_id, shipper_name, phone)
    SELECT shipper_id, shipper_name, phone
    FROM silver.stg_shippers
    ORDER BY shipper_id;

INSERT INTO gold.dim_product
    (product_id, product_name, unit, list_price, category_name, category_description,
     supplier_name, supplier_city, supplier_country)
    SELECT p.product_id, p.product_name, p.unit, p.unit_price,
           c.category_name, c.description,
           s.supplier_name, s.city, s.country
    FROM silver.stg_products p
    LEFT JOIN silver.stg_categories c ON c.category_id = p.category_id
    LEFT JOIN silver.stg_suppliers  s ON s.supplier_id = p.supplier_id
    ORDER BY p.product_id;

INSERT INTO gold.fact_sales
    (order_detail_id, order_id, date_key, customer_key, product_key,
     employee_key, shipper_key, quantity, unit_price, total_amount)
    SELECT od.order_detail_id,
           od.order_id,
           to_char(o.order_date, 'YYYYMMDD')::INT,
           c.customer_key,
           p.product_key,
           e.employee_key,
           s.shipper_key,
           od.quantity,
           p.list_price,
           od.quantity * p.list_price
    FROM silver.stg_order_details od
    JOIN silver.stg_orders    o ON o.order_id    = od.order_id
    JOIN gold.dim_customer    c ON c.customer_id = o.customer_id
    JOIN gold.dim_product     p ON p.product_id  = od.product_id
    JOIN gold.dim_employee    e ON e.employee_id = o.employee_id
    JOIN gold.dim_shipper     s ON s.shipper_id  = o.shipper_id
    ORDER BY od.order_detail_id;

COMMIT;
