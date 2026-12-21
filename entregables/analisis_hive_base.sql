CREATE DATABASE IF NOT EXISTS retail_db;
USE retail_db;

DROP TABLE IF EXISTS ventas_sin_particion;
CREATE EXTERNAL TABLE ventas_sin_particion (
    invoice_no STRING,
    stock_code STRING,
    description STRING,
    quantity INT,
    invoice_date STRING,
    unit_price DOUBLE,
    customer_id INT,
    country STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/user/efri1610/retail_data/'
TBLPROPERTIES ("skip.header.line.count"="1");

-- Consulta 1: Top 10 paises por facturacion total y volumen de pedidos (SIN PARTICIONAR)
SELECT 
    country,
    COUNT(DISTINCT invoice_no) AS total_pedidos,
    SUM(quantity) AS unidades_vendidas,
    ROUND(SUM(quantity * unit_price), 2) AS ingresos_totales
FROM ventas_sin_particion
WHERE quantity > 0 AND unit_price > 0
GROUP BY country
ORDER BY ingresos_totales DESC
LIMIT 10;

-- Consulta 2: Top 10 productos mas vendidos por ingresos
SELECT 
    stock_code,
    MAX(description) AS producto,
    SUM(quantity) AS unidades_vendidas,
    ROUND(SUM(quantity * unit_price), 2) AS ingresos_totales
FROM ventas_sin_particion
WHERE quantity > 0 AND unit_price > 0
GROUP BY stock_code
ORDER BY ingresos_totales DESC
LIMIT 10;
