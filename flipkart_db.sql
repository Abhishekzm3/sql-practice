select * from products;
-- Products costing more than 10000, most expensive first
select name, price from products where price >1000 order by price desc; 

-- Average price per category
select category, AVG(price) from products group by category; 

-- Products with stock below 30
select name, stock_quantity from products where stock_quantity < 30;

-- Total inventory value (price x stock)
select SUM(price * stock_quantity) from products;

-- Products added in March or April
select added_on from products where 
added_on between '2026-03-01' AND '2026-04-30';



