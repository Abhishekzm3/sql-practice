select * from products;

select name, price,
case
 when price < 5000 then 'cheap product'
 when price between 5000 and 60000 then 'mid range product'
 else 'expensive product'
 end as price_category
 from products
 order by price asc;

-- add the above data / price_category in real table products
 alter table products 
 add column price_category text;

 update products
 set price_category = case
 when price < 5000 then 'cheap'
 when price between 5000 and 60000 then 'moderate'
 else 'expensive'
 end;
 

 --inside an aggregate function to get counts in one query --- remember just count

 select
 count(*) filter (where price < 5000) as cheap_product,
 count(*) filter (where price between 5000 and 60000) as mid_range_product,
 count(*) filter (where price > 60000) as expensive_products
 from products;


 SELECT name, price, price_category
FROM products
ORDER BY price ASC;