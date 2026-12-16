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
--Count the number of products in each category
select category, count(*) from products
group by category
order by count(*) desc;

--Find the total stock quantity for each category
select category, sum(stock_quantity) as total_stock_quantity
from products
group by category;

--Find the average product price for each category
select category, round(avg(price),2) as avg_prod_price
from products
group by category;

--Find the minimum and maximum price for each category
select category,
min(price) as min_price,
max(price) as max_price
from products
group by category;

--Find categories containing more than one product
select category, count(*) as quantity from products
group by category
having count(*) > 1
order by count(*) desc;

--Find categories having an average price greater than ₹10,000
select category, round(avg(price),2) as avg_prod_price
from products
group by category
having avg(price) > 10000;

--Count only active products in each category
SELECT category, COUNT(*) AS active_count
FROM products
WHERE is_available = TRUE
GROUP BY category
order by active_count DESC, category ASC;

--Find categories containing more than one active product
SELECT category, COUNT(*) AS active_count
FROM products
WHERE is_available = TRUE
GROUP BY category
having COUNT(*) > 1
order by active_count DESC, category ASC;

--Find the total inventory value for each category
SELECT category, sum(price * stock_quantity) as total_inventory_value
from products
group by category;

--Find the category with the highest total stock quantity
select category, max(stock_quantity) as highest_total_stock
from products
group by category
order by highest_total_stock DESC
limit 1;

--Group products by category and active status, and count each group
SELECT category,
       is_available,
       COUNT(*) AS total_products
FROM products
GROUP BY category, is_available
ORDER BY total_products DESC;

--Find the top two categories by inventory value, considering only active products and categories with more than one active product
select category, sum(price * stock_quantity) AS inventory_value
from products 
where is_available= true
group by category
having count(is_available) > 1
ORDER BY inventory_value DESC
limit 2;

--Search names that start with a certain letter
SELECT name
FROM products
WHERE name LIKE 'P%';