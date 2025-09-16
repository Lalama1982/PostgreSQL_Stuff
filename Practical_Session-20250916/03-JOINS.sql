SELECT *
FROM sales_data_backup
/
SELECT * 
FROM sales_territories
ORDER BY territorykey
/
-- INNER JOIN
SELECT s.orderdate, s.ordernumber, s.territorykey, t.region
FROM sales_data_backup AS s
             INNER JOIN sales_territories AS t ON t.territorykey = s.territorykey;
/
-- LEFT JOIN
SELECT s.orderdate, s.ordernumber, s.territorykey, t.region
FROM sales_data_backup AS s
             LEFT JOIN sales_territories AS t ON t.territorykey = s.territorykey
WHERE t.region IS NULL			 