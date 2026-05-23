CREATE OR REPLACE TABLE `retail-etl-warehouse.retail_dw.fact_sales_partitioned`
PARTITION BY order_date CLUSTER BY customer_id AS
SELECT
    InvoiceNo AS invoice_no,
    CAST(CustomerID AS STRING) AS customer_id,
    StockCode AS product_id,
    Quantity,
    UnitPrice,
    Quantity * UnitPrice AS revenue,
    DATE(InvoiceDate) AS order_date,
    Country

FROM `retail-etl-warehouse.retail_dw.online_retail_raw`

WHERE Quantity > 0
AND UnitPrice > 0
AND CustomerID IS NOT NULL;