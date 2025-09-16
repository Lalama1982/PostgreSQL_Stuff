SELECT *
FROM sales_data
--WHERE customerkey = '23694'
ORDER BY territorykey, productkey, customerkey
/
UPDATE sales_data set territorykey = 11 WHERE customerkey = '23694';
/
DROP TABLE sales_data_backup;
/
CREATE TABLE sales_data_backup AS
SELECT * FROM sales_data;
/
SELECT *
FROM sales_data_backup