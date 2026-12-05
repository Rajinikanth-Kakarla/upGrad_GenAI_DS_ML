create database supplychain;
use supplychain;

select * from supply_chain;

select count(*) as total_rows from supply_chain;

select * from supply_chain limit 10;

describe supply_chain;

select column_name from information_schema.columns where table_name = 'supply_chain';

select `order status`, count(*) as total_orders from supply_chain group by `order status` order by total_orders desc;

select date_format(`order date`, '%y-%m') as order_month, count(distinct `order id`) as total_orders, round(sum(sales), 2) as total_sales from supply_chain group by order_month order by total_sales desc;

select `product name`, `category name`, sum(`order item quantity`) as units_sold, round(sum(sales), 2) as total_revenue from supply_chain group by `product name`, `category name` order by total_revenue desc limit 10;

select `customer segment`, count(distinct `order id`) as total_orders, round(sum(sales), 2) as total_sales, round(avg(sales), 2) as avg_order_value from supply_chain group by `customer segment` order by total_sales desc;

select `shipping mode`, count(*) as total_shipments, sum(late_delivery_risk) as late_deliveries, round(100.0 * sum(late_delivery_risk) / count(*), 2) as late_rate_pct from supply_chain group by `shipping mode` order by late_rate_pct desc;

select `category name`, round(avg(`days for shipping (real)`), 2) as avg_actual_days, round(avg(`days for shipment (scheduled)`), 2) as avg_scheduled_days, round(avg(`days for shipping (real)`) - avg(`days for shipment (scheduled)`), 2) as avg_delay_days from supply_chain group by `category name` order by avg_delay_days desc;

select `order region`, count(*) as total_orders, sum(case when `order status` = 'complete' then 1 else 0 end) as completed, round(100.0 * sum(case when `order status` = 'complete' then 1 else 0 end) / count(*), 2) as fill_rate_pct from supply_chain group by `order region` order by fill_rate_pct desc;

select case when `order item discount` > 0.2 then 'high discount (>20%)' else 'normal discount (<=20%)' end as discount_group, count(*) as total_orders, round(avg(`order item profit ratio`) * 100, 2) as avg_profit_pct, round(sum(sales), 2) as total_sales from supply_chain group by discount_group;

with monthly_sales as (select date_format(`order date`, '%y-%m') as order_month, round(sum(sales), 2) as monthly_revenue from supply_chain group by order_month) select order_month, monthly_revenue, round(avg(monthly_revenue) over (order by order_month rows between 2 preceding and current row), 2) as rolling_3mo_avg from monthly_sales order by order_month;

with ranked_products as (select `category name`, `product name`, round(sum(sales), 2) as total_sales, rank() over (partition by `category name` order by sum(sales) desc) as sales_rank from supply_chain group by `category name`, `product name`) select `category name`, `product name`, total_sales, sales_rank from ranked_products where sales_rank <= 3 order by `category name`, sales_rank;

with region_stats as (select `order region`, count(*) as total_orders, round(100.0 * sum(late_delivery_risk) / count(*), 2) as late_rate from supply_chain group by `order region`), global_avg as (select round(avg(late_rate), 2) as avg_late_rate from region_stats) select r.`order region`, r.late_rate, g.avg_late_rate, 'underperforming' as status from region_stats r cross join global_avg g where r.late_rate > g.avg_late_rate order by r.late_rate desc;

with customer_value as (select `customer id`, `customer segment`, `order country`, count(distinct `order id`) as total_orders, round(sum(sales), 2) as lifetime_revenue, round(avg(sales), 2) as avg_order_value from supply_chain group by `customer id`, `customer segment`, `order country`) select `customer id`, `customer segment`, `order country`, total_orders, lifetime_revenue, avg_order_value, rank() over (order by lifetime_revenue desc) as clv_rank from customer_value order by clv_rank limit 20;

select count(distinct col) from supply_chain;

select sum(sales), avg(`days for shipping (real)`) from supply_chain;

select date_format(`order date`, '%y-%m') from supply_chain;

select case when late_delivery_risk = 1 then 'late' end from supply_chain;

select rank() over (partition by col order by val) from supply_chain;

with department_stats as (
    select
        `department name`,
        count(distinct `order id`) as total_orders,
        round(sum(sales), 2) as total_revenue,
        round(avg(late_delivery_risk) * 100, 2) as avg_late_delivery_rate,
        round(avg(`order item profit ratio`) * 100, 2) as avg_profit_ratio
    from supply_chain
    group by `department name`
),
shipping_mode_counts as (
    select
        `department name`,
        `shipping mode`,
        count(*) as mode_count,
        row_number() over (
            partition by `department name`
            order by count(*) desc
        ) as mode_rank
    from supply_chain
    group by `department name`, `shipping mode`
)
select
    d.`department name`,
    d.total_orders,
    d.total_revenue,
    d.avg_late_delivery_rate,
    d.avg_profit_ratio,
    s.`shipping mode` as most_popular_shipping_mode
from department_stats d
join shipping_mode_counts s
    on d.`department name` = s.`department name`
where s.mode_rank = 1
order by d.total_revenue desc;

with yearly_sales as (
    select
        year(`order date`) as order_year,
        `category name`,
        round(sum(sales), 2) as total_sales
    from supply_chain
    group by year(`order date`), `category name`
),
sales_growth as (
    select
        order_year,
        `category name`,
        total_sales,
        lag(total_sales) over (
            partition by `category name`
            order by order_year
        ) as previous_year_sales
    from yearly_sales
)
select
    order_year,
    `category name`,
    total_sales,
    previous_year_sales,
    round(
        100.0 * (total_sales - previous_year_sales)
        / nullif(previous_year_sales, 0),
        2
    ) as yoy_growth_pct,
    case
        when total_sales > previous_year_sales then 'growing'
        when total_sales < previous_year_sales then 'declining'
        else 'no change'
    end as growth_status
from sales_growth
order by `category name`, order_year;

with anomalies as (
    select
        `order id`,
        `order region`,
        `days for shipping (real)`,
        `days for shipment (scheduled)`,
        `days for shipping (real)` - `days for shipment (scheduled)` as excess_days
    from supply_chain
    where `days for shipping (real)` >
          `days for shipment (scheduled)` + 5
      and `order status` = 'complete'
)
select
    `order region`,
    count(*) as anomaly_count,
    round(avg(excess_days), 2) as avg_excess_days
from anomalies
group by `order region`
order by anomaly_count desc;

select
    count(*) as total_anomalies
from supply_chain
where `days for shipping (real)` >
      `days for shipment (scheduled)` + 5
  and `order status` = 'complete';

select
    `order country`,
    count(distinct `order id`) as total_orders,
    round(sum(sales), 2) as total_revenue,
    round(
        sum(sales * `order item profit ratio`),
        2
    ) as total_profit,
    round(
        100.0 * sum(sales * `order item profit ratio`)
        / nullif(sum(sales), 0),
        2
    ) as profit_margin_pct
from supply_chain
group by `order country`
having count(distinct `order id`) > 500
order by total_profit desc;