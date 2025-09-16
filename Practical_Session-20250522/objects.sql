CREATE DATABASE lmydb WITH ENCODING 'UTF8' LC_COLLATE='English_United States' LC_CTYPE='English_United States';

testdb
/
GRANT TEMP ON DATABASE testdb TO postgres;
/
select version();
/
AT "postgres"
/
create table sales_data(
orderdate date,
stockdate date, 
ordernumber varchar(20),
productkey numeric,
customerkey numeric,
territorykey numeric, 
orderlineitem numeric,
orderquantity numeric
);
/
select *
from sales_data
/
CREATE TABLE sales_territories(
territorykey numeric,
region varchar(50),
country varchar(50),
continent varchar(50)
);
/
create table sales_data_2(
orderdate date,
stockdate date, 
ordernumber varchar(20),
productkey numeric,
customerkey numeric,
territorykey numeric, 
orderlineitem numeric,
orderquantity numeric
)PARTITION BY RANGE (orderdate);
/
CREATE TABLE sales_january PARTITION OF sales_data_2
FOR VALUES FROM ('2022-01-01') TO ('2022-02-01');
CREATE TABLE sales_februrary PARTITION OF sales_data_2
FOR VALUES FROM ('2022-02-01') TO ('2022-03-01');
CREATE TABLE sales_march PARTITION OF sales_data_2
FOR VALUES FROM ('2022-03-01') TO ('2022-04-01');
CREATE TABLE sales_april PARTITION OF sales_data_2
FOR VALUES FROM ('2022-04-01') TO ('2022-05-01');
CREATE TABLE sales_may PARTITION OF sales_data_2
FOR VALUES FROM ('2022-05-01') TO ('2022-06-01');
CREATE TABLE sales_june PARTITION OF sales_data_2
FOR VALUES FROM ('2022-06-01') TO ('2022-07-01');
/