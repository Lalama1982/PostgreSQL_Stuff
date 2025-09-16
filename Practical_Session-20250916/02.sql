select *
from sales_data_backup
--WHERE orderquantity < 0
order by ordernumber
/
--Add a Column:
ALTER TABLE sales_data_backup ADD COLUMN order_value NUMERIC(10, 2);
/
--Modify a Column:
ALTER TABLE sales_data_backup ALTER COLUMN ordernumber TYPE VARCHAR(50);
/
--Add a Constraint:
ALTER TABLE sales_data_backup 
  ADD CONSTRAINT chk_orderquantity CHECK (orderquantity >= 0);
-- testing
UPDATE sales_data_backup set orderquantity = -3 WHERE ordernumber = 'SO61270';
COMMIT;
/
--Remove a Column:
ALTER TABLE sales_data_backup DROP COLUMN order_value;
