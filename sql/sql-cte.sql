-- cte
use operations;

with recursive cte_union_city as (
select city from customers_2023
union
select city from customers_2024
)
select *  from cte_union_city;



