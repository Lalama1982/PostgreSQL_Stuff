select * from sales_data;
/
SELECT TO_CHAR(ORDERDATE, 'YYYYMM') AS period, SUM(orderquantity) AS qty
FROM sales_data
GROUP BY TO_CHAR(ORDERDATE, 'YYYYMM')
/
WITH mth_qty AS (
SELECT TO_CHAR(ORDERDATE, 'YYYYMM') AS period, SUM(orderquantity) AS qty
FROM sales_data
GROUP BY TO_CHAR(ORDERDATE, 'YYYYMM')
)
SELECT period,
       LAG(qty, 1, 0) OVER (ORDER BY period) AS prev_qty,
	   qty,
	   LEAD(qty, 1, 0) OVER (ORDER BY period) AS next_qty
FROM mth_qty
ORDER BY period;