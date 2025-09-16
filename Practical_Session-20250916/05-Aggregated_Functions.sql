SELECT * FROM sales_data_backup;
/
SELECT productkey, COUNT(*) AS total_rows, COUNT(orderquantity > 500) AS total_rows_grt500,
       SUM(orderquantity) AS total_orderqty 
FROM sales_data_backup GROUP BY productkey;
/
SELECT territorykey, COUNT(*) AS total_rows, 
       SUM(orderquantity) AS total_orderqty 
FROM sales_data_backup GROUP BY territorykey;
/
SELECT productkey, COUNT(*), SUM(orderquantity) AS total_orderqty 
FROM sales_data_backup 
GROUP BY productkey
HAVING SUM(orderquantity) < 100;
/
SELECT territorykey, productkey, customerkey, COUNT(*),
       ROW_NUMBER() OVER (PARTITION BY territorykey, productkey ORDER BY customerkey) AS rno
FROM sales_data
--WHERE customerkey = '23694'
GROUP BY territorykey, productkey, customerkey
ORDER BY territorykey, productkey, customerkey
/
SELECT territorykey, productkey, customerkey
FROM (
    SELECT territorykey, productkey, customerkey, COUNT(*),
           ROW_NUMBER() OVER (PARTITION BY territorykey, productkey ORDER BY customerkey) AS rno
    FROM sales_data
    --WHERE customerkey = '23694'
    GROUP BY territorykey, productkey, customerkey
) x
WHERE x.rno <= 3
ORDER BY territorykey, productkey, customerkey
/
select *
from sales_data
where 1=1
and (territorykey, productkey, customerkey)
in
(
SELECT territorykey, productkey, customerkey
FROM (
    SELECT territorykey, productkey, customerkey, COUNT(*),
           ROW_NUMBER() OVER (PARTITION BY territorykey, productkey ORDER BY customerkey) AS rno
    FROM sales_data
    --WHERE customerkey = '23694'
    GROUP BY territorykey, productkey, customerkey
) x
WHERE x.rno <= 3  
)