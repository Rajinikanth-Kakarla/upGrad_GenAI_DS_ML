create database csv;
use csv;

select * from bigbasket_products;

with topratedproducts as 
(select product, rating 
from bigbasket_products 
order by 
rating desc limit 5) 

select * from topratedproducts;

with recursive categoryhierarchy as 
(select category as parent, sub_category as child, 1 as level 
from bigbasket_products 
where category = 'fruits & vegetables' 
union all 
select bb.category as parent, bb.sub_category as child, ch.level + 1 
from bigbasket_products bb 
inner join 
categoryhierarchy ch 
on bb.category = ch.child) 

select * from categoryhierarchy;

with salesbycategory as 
(select category, sum(sale_price) as total_sales 
from bigbasket_products 
group by category) 

select * from salesbycategory;

with pricedetails as 
(select product, sale_price, market_price, ((market_price - sale_price) / market_price) * 100 as discount_percentage 
from bigbasket_products), 
highdiscountproducts as 
(select product, discount_percentage 
from pricedetails 
where discount_percentage > 20) 

select * from highdiscountproducts;

with filteredproducts as 
(select product, category, brand, sale_price, rating 
from bigbasket_products 
where sale_price < 100 and rating > 4.0),
brandaverageprice as 
(select brand, avg(sale_price) as avg_price 
from filteredproducts 
group by brand) 
select fp.product, fp.category, fp.brand, fp.sale_price, fp.rating, bap.avg_price 
from filteredproducts fp 
inner join brandaverageprice bap 
on fp.brand = bap.brand;