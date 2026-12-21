USE retail_db;
SET hive.exec.dynamic.partition = true;
SET hive.exec.dynamic.partition.mode = nonstrict;

DROP TABLE IF EXISTS ventas_particionadas;
CREATE TABLE ventas_particionadas (
    invoice_no STRING,
    stock_code STRING,
    description STRING,
    quantity INT,
    invoice_date STRING,
    unit_price DOUBLE,
    customer_id INT
)
PARTITIONED BY (country STRING)
STORED AS PARQUET;

INSERT OVERWRITE TABLE ventas_particionadas PARTITION(country)
SELECT invoice_no, stock_code, description, quantity, invoice_date, unit_price, customer_id, country
FROM ventas_sin_particion;

-- Comparativa de consulta filtrada por pais (antes vs despues de particionar + formato Parquet)
SELECT COUNT(*) AS pedidos, ROUND(SUM(quantity * unit_price), 2) AS total_espana
FROM ventas_sin_particion
WHERE country = 'Spain' AND quantity > 0 AND unit_price > 0;

SELECT COUNT(*) AS pedidos, ROUND(SUM(quantity * unit_price), 2) AS total_espana
FROM ventas_particionadas
WHERE country = 'Spain' AND quantity > 0 AND unit_price > 0;
