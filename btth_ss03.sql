CREATE DATABASE ss03;
USE ss03;

DROP TABLE products;
CREATE TABLE products (
	product_id CHAR(5) PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL UNIQUE,
    product_size CHAR(5),
    product_price DECIMAL(10,2) DEFAULT(0)
);
INSERT INTO products 
VALUES 
	('P01', 'Áo sơ mi trắng', 'L', 250000),
    ('P02', 'Quần Jean xanh', 'M', 450000),
    ('P03', 'Áo thun Basic', 'XL', 150000),
    ('P04', 'Áo hoodie', NULL, -200000);
UPDATE products
SET product_price = 400000
WHERE product_id = 'P02';
UPDATE products
SET product_price = product_price * 1.1;
DELETE FROM products 
WHERE product_id = 'P03';
SELECT*FROM products;
SELECT product_name, product_size FROM products;
SELECT *FROM products WHERE product_price > 300000