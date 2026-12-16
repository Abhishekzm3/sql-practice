select * from products;

-- Count the total number of products
select count(*) from products;

--Find the sum of all product prices
select sum(price) from products;

--Find the average price of all products
select avg(price) as avg_price 
from products;

--Find the cheapest product price.
select min(price) cheapest_product
from products;

--find the most expensive product price
select max(price) mostExpensive_product
from products;

--Find the total quantity of all products
select sum(stock_quantity) as total_quantity
from products;

--Find the average price with 2 decimal places of products in the Mobiles category
select round(avg(price),2) as avg_mobile_price
from products
where category ='Mobiles';

--Count the total number of unique categories
select count(*) from (
select distinct category from products
);

--Find the total inventory value using price × quantity
select sum(price * stock_quantity) as total_inventory
from products;

--find the second-highest distinct product price
select distinct price as second_heighest_price
from products
order by price desc
limit 1 offset 1;

--Retrieve COUNT, SUM, AVG, MIN and MAX in a single query
select
count(*)as total_count,
sum(price) as total_price,
avg(price) as avg_price,
min(price) as min_price,
max(price) as max_price
from products;

----------------------GROUP BY and HAVING--------------------------
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;
