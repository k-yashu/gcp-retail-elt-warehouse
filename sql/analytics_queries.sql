-- Total Revenue
SELECT ROUND(SUM(revenue),2) AS total_revenue
FROM `retail-etl-warehouse.retail_dw.fact_sales`;

-- Top Products

SELECT product_id, ROUND(SUM(revenue),2) AS total_sales FROM `retail-etl-warehouse.retail_dw.fact_sales`
GROUP BY product_id
ORDER BY total_sales DESC
LIMIT 10;

-- Revenue By Country

SELECt Country, ROUND(SUM(revenue),2) AS total_revenue
FROM `retail-etl-warehouse.retail_dw.fact_sales`
GROUP BY Country
ORDER BY total_revenue DESC;

-- Monthly Sales Trend
SELECT  EXTRACT(YEAR FROM order_date) AS year, EXTRACT(MONTH FROM order_date) AS month, ROUND(SUM(revenue),2) AS monthly_sales
FROM `retail-etl-warehouse.retail_dw.fact_sales`
GROUP BY year, month
ORDER BY year, month;