DROP INDEX idx_sales_ckey;
/
SELECT * 
FROM sales_data
WHERE customerkey = 11018
ORDER BY orderdate DESC
/
EXPLAIN SELECT * FROM sales_data WHERE customerkey = 11018
/*
"Seq Scan on sales_data  (cost=0.00..644.51 rows=3 width=42)"
"  Filter: (customerkey = '11018'::numeric)"
*/
/
CREATE INDEX idx_sales_ckey ON sales_data(customerkey);
/
EXPLAIN SELECT * FROM sales_data WHERE customerkey = 11018
/*
"Bitmap Heap Scan on sales_data  (cost=4.31..15.41 rows=3 width=42)"
"  Recheck Cond: (customerkey = '11018'::numeric)"
"  ->  Bitmap Index Scan on idx_sales_ckey  (cost=0.00..4.31 rows=3 width=0)"
"        Index Cond: (customerkey = '11018'::numeric)"
*/