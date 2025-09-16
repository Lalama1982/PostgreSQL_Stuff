select * from sales_data;
/
SELECT productkey, orderdate,
    ROW_NUMBER() OVER (PARTITION BY productkey ORDER BY orderdate) AS rno_by_prod_qty
FROM sales_data
WHERE productkey > 214
ORDER BY productkey, orderdate;
/
SELECT sd.productkey, sd.orderdate, sd.rno_by_prod_qty
FROM (
	SELECT productkey, orderdate,
	    ROW_NUMBER() OVER (PARTITION BY productkey ORDER BY orderdate DESC) AS rno_by_prod_qty
	FROM sales_data
) sd
WHERE sd.rno_by_prod_qty = 1;