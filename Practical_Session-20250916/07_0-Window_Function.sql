select * from sales_data;
/
SELECT productkey, orderquantity, orderdate,
    SUM(orderquantity) OVER (PARTITION BY productkey ORDER BY orderdate) AS running_total
FROM sales_data
ORDER BY productkey, orderquantity, orderdate;
/
SELECT territorykey, productkey,
    RANK() OVER (PARTITION BY territorykey ORDER BY productkey) AS rank_by_terr_prod,
	DENSE_RANK() OVER (PARTITION BY territorykey ORDER BY productkey) AS dense_rank_by_terr_prod,
	ROW_NUMBER() OVER (PARTITION BY territorykey ORDER BY productkey) AS rno_by_terr_prod
FROM sales_data
where territorykey = 2
--ORDER BY territorykey, productkey;


