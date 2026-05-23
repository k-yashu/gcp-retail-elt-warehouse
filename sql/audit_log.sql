CREATE OR REPLACE TABLE `retail-etl-warehouse.retail_dw.etl_audit_log`
(
    pipeline_name STRING,
    load_timestamp TIMESTAMP,
    records_processed INT64,
    status STRING
);

INSERT INTO `retail-etl-warehouse.retail_dw.etl_audit_log`
VALUES
(
    'fact_sales_incremental_load',
    CURRENT_TIMESTAMP(),
    500,
    'SUCCESS'
);

SELECT *FROM `retail-etl-warehouse.retail_dw.etl_audit_log`
ORDER BY load_timestamp DESC;