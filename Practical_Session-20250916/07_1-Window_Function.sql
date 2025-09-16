CREATE TABLE products (
    product_id serial PRIMARY KEY,
    product_name VARCHAR (255) NOT NULL,
    price DECIMAL (11, 2),
    group_id INT NOT NULL
);
/
INSERT INTO products (product_name, group_id, price)
VALUES
    ('prod#1', 1, 200),
    ('prod#2', 1, 400),
    ('prod#3', 1, 500),
    ('prod#4', 1, 900),
    ('prod#5', 2, 1200),
    ('prod#6', 2, 700),
    ('prod#7', 2, 700),
    ('prod#8', 2, 800),
    ('prod#9', 3, 700),
    ('prod#10', 3, 150),
    ('prod#11', 3, 200);
/
SELECT * FROM products;
/
SELECT product_id, product_name, price,
       DENSE_RANK() OVER (ORDER BY price DESC) price_dense_rank,
	   RANK() OVER (ORDER BY price DESC) price_rank 
FROM products
order by price DESC