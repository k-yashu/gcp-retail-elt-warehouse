CREATE OR REPLACE TABLE `retail-etl-warehouse.retail_dw.dim_customer` AS
SELECT DISTINCT CAST(CustomerID AS STRING) AS customer_id, Country FROM `retail-etl-warehouse.retail_dw.online_retail_raw`
WHERE CustomerID IS NOT NULL;



CREATE OR REPLACE TABLE `retail-etl-warehouse.retail_dw.dim_product` AS
SELECT DISTINCT StockCode AS product_id, Description AS product_name FROM `retail-etl-warehouse.retail_dw.online_retail_raw`;



CREATE OR REPLACE TABLE `retail-etl-warehouse.retail_dw.dim_date` AS
SELECT DISTINCT DATE(InvoiceDate) AS order_date, EXTRACT(YEAR FROM InvoiceDate) AS year, EXTRACT(MONTH FROM InvoiceDate) AS month, EXTRACT(QUARTER FROM InvoiceDate) AS quarter
FROM `retail-etl-warehouse.retail_dw.online_retail_raw`;