-- Creating Database --
CREATE DATABASE Zepto;
USE zepto;
DROP TABLE zepto_orders;

SELECT * from zepto_orders LIMIT 5;

-- Adding id column --
ALTER TABLE zepto_orders
ADD id SERIAL PRIMARY KEY;

-- -----------------------------------------------------------Data Exploration ----------------------------------------------------------------------------------------

-- --------------------------count of rows--------------------------------
SELECT COUNT(*) FROM zepto_orders;

-- --------------------------null values----------------------------------
SELECT * FROM zepto_orders
WHERE category IS NULL
OR name IS NULL
OR mrp IS NULL
OR discountPercent IS NULL
OR availableQuantity IS NULL
OR discountedSellingPrice IS NULL
OR weightInGms IS NULL
OR outOfStock IS NULL
OR quantity IS NULL ;

-- -------------------------different product categories---------------------
SELECT DISTINCT category
FROM zepto_orders
ORDER BY category;

-- -------------------------out of stock vs in stock-------------------------
SELECT outOfStock, COUNT(id)
FROM zepto_orders
GROUP BY outOfStock;

SELECT category,COUNT(id)
FROM zepto_orders
WHERE outOfStock='TRUE'
GROUP BY category;


