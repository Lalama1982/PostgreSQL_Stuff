EXPLAIN 
SELECT *
FROM sales_data_2
/
EXPLAIN 
SELECT *
FROM sales_data_2
where orderdate >= '2022-01-01' AND orderdate < '2022-02-01';
/
EXPLAIN 
SELECT *
FROM sales_data
where orderdate >= '2022-01-01' AND orderdate <= '2022-02-01';