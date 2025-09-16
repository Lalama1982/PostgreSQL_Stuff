SELECT *
FROM sales_data_backup
/
SELECT * 
FROM sales_territories
ORDER BY territorykey
/
WITH sales_regions AS (
    SELECT
	    t.region,
        s.productkey,
        SUM(s.orderquantity) orders_terr_prd
    FROM
        sales_data s
    INNER JOIN
        sales_territories t USING (territorykey)
	GROUP BY t.region, s.productkey
)
SELECT * FROM sales_regions;