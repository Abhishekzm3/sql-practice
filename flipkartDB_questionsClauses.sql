select * from products;

-- name and price for all products 
select name, price from products;

-- show all the products where category is mobile
select * from products
where category='Mobiles';

-- group products by category show each category once
select category, COUNT(*) 
from products
group by category;

--show categories that have more than 1 product(use after group by) 
select category, count(*)
from products
group by category
having count(*) > 1;

--show all the products sorted by price in ASC order 
select name,price from products
order by price ASC;

-- show only the first 3 products from the table 
select * from products 
order by product_id asc
limit 3;

-- show product name as "item_name" and price as "item_price"
select name as item_name, price as item_price
from products;

--show all the unique categories from the products
select distinct category from products;


