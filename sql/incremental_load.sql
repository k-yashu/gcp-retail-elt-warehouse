CREATE OR REPLACE TABLE `retail-etl-warehouse.retail_dw.new_sales_data` AS

SELECT * FROM `retail-etl-warehouse.retail_dw.online_retail_raw`
WHERE DATE(InvoiceDate) > '2011-09-01';
INSERT INTO `retail-etl-warehouse.retail_dw.fact_sales_partitioned`
SELECT
    InvoiceNo AS invoice_no,
    CAST(CustomerID AS STRING) AS customer_id,
    StockCode AS product_id,
    Quantity,
    UnitPrice,
    Quantity * UnitPrice AS revenue,
    DATE(InvoiceDate) AS order_date,
    Country

FROM `retail-etl-warehouse.retail_dw.new_sales_data`

WHERE DATE(InvoiceDate) >
(
    SELECT MAX(order_date)
    FROM `retail-etl-warehouse.retail_dw.fact_sales_partitioned`
);