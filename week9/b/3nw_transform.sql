\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS gold.dim_customer (
    customer_id  INT NOT NULL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    city         VARCHAR(45),
    country      VARCHAR(45)
);

CREATE TABLE IF NOT EXISTS gold.dim_employee (
    employee_id INT NOT NULL PRIMARY KEY,
    last_name   VARCHAR(45) NOT NULL,
    first_name  VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_shipper (
    shipper_id   INT NOT NULL PRIMARY KEY,
    shipper_name VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_supplier (
    supplier_id   INT NOT NULL PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    country       VARCHAR(45)
);

CREATE TABLE IF NOT EXISTS gold.dim_category (
    category_id   INT NOT NULL PRIMARY KEY,
    category_name VARCHAR(45) NOT NULL,
    description   VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS gold.dim_product (
    product_id   INT NOT NULL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    unit_price   NUMERIC(10,2),
    category_id  INT NOT NULL REFERENCES gold.dim_category (category_id),
    supplier_id  INT NOT NULL REFERENCES gold.dim_supplier (supplier_id)
);

CREATE TABLE IF NOT EXISTS gold.fact_sales (
    sale_id      INT NOT NULL PRIMARY KEY,
    order_id     INT NOT NULL,
    quantity     INT NOT NULL,
    unit_price   NUMERIC(10,2) NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    employee_id  INT NOT NULL REFERENCES gold.dim_employee (employee_id),
    shipper_id   INT NOT NULL REFERENCES gold.dim_shipper (shipper_id),
    product_id   INT NOT NULL REFERENCES gold.dim_product (product_id),
    customer_id  INT NOT NULL REFERENCES gold.dim_customer (customer_id)
);

CREATE INDEX IF NOT EXISTS idx_fact_sales_employee ON gold.fact_sales (employee_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_shipper  ON gold.fact_sales (shipper_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_product  ON gold.fact_sales (product_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_customer ON gold.fact_sales (customer_id);

BEGIN;

TRUNCATE gold.fact_sales, gold.dim_product, gold.dim_category, gold.dim_supplier,
         gold.dim_shipper, gold.dim_employee, gold.dim_customer;

INSERT INTO gold.dim_customer (customer_id, company_name, contact_name, city, country)
    SELECT customer_id, company_name, contact_name, city, country
    FROM silver.stg_customers
    ORDER BY customer_id;

INSERT INTO gold.dim_employee (employee_id, last_name, first_name)
    SELECT employee_id, last_name, first_name
    FROM silver.stg_employees
    ORDER BY employee_id;

INSERT INTO gold.dim_shipper (shipper_id, shipper_name)
    SELECT shipper_id, shipper_name
    FROM silver.stg_shippers
    ORDER BY shipper_id;

INSERT INTO gold.dim_supplier (supplier_id, supplier_name, country)
    SELECT supplier_id, supplier_name, country
    FROM silver.stg_suppliers
    ORDER BY supplier_id;

INSERT INTO gold.dim_category (category_id, category_name, description)
    SELECT category_id, category_name, description
    FROM silver.stg_categories
    ORDER BY category_id;

INSERT INTO gold.dim_product (product_id, product_name, unit_price, category_id, supplier_id)
    SELECT product_id, product_name, unit_price, category_id, supplier_id
    FROM silver.stg_products
    ORDER BY product_id;

INSERT INTO gold.fact_sales
    (sale_id, order_id, quantity, unit_price, total_amount,
     employee_id, shipper_id, product_id, customer_id)
    SELECT od.order_detail_id,
           od.order_id,
           od.quantity,
           p.unit_price,
           od.quantity * p.unit_price,
           o.employee_id,
           o.shipper_id,
           od.product_id,
           o.customer_id
    FROM silver.stg_order_details od
    JOIN silver.stg_orders   o ON o.order_id   = od.order_id
    JOIN silver.stg_products p ON p.product_id = od.product_id
    ORDER BY od.order_detail_id;

COMMIT;
