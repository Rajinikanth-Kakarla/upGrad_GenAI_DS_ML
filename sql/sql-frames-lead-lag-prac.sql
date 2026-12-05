-- sql frames lead lag q1- q50

use project_2_upgrad;

select programmer_name, salary,
       sum(salary) over (
           order by salary
           rows between unbounded preceding and current row
       ) as running_total
from programmers;

select programmer_name, salary,
       avg(salary) over (
           order by salary
           rows between 1 preceding and 1 following
       ) as moving_avg_3
from programmers;

select programmer_name, doj, salary,
       min(salary) over (
           order by doj
           rows between unbounded preceding and current row
       ) as running_min_salary
from programmers;

select programmer_name, salary,
       max(salary) over (
           order by salary
           rows between 2 preceding and current row
       ) as rolling_max
from programmers;

select programmer_name, salary,
       sum(salary) over (
           rows between unbounded preceding and unbounded following
       ) as grand_total
from programmers;

select programmer_name, doj,
       count(*) over (
           order by doj
           rows between unbounded preceding and current row
       ) as running_count
from programmers;

select programmer_name, primary_language, salary,
       sum(salary) over (
           partition by primary_language
           order by salary
           rows between unbounded preceding and current row
       ) as cumulative_salary
from programmers;

select programmer_name, primary_language, salary,
       round(
           salary * 100.0 /
           sum(salary) over (
               partition by primary_language
               rows between unbounded preceding and unbounded following
           ), 2
       ) as pct_of_group
from programmers;

select programmer_name, software_name, development_cost, software_cost,
       sum(development_cost) over (
           order by software_cost
           rows between 3 preceding and current row
       ) as rolling_dev_cost
from software;

select programmer_name, salary,
       sum(salary) over (
           order by salary
           range between unbounded preceding and current row
       ) as range_cumulative
from programmers;

select programmer_name, salary,
       max(salary) over (
           rows between unbounded preceding and unbounded following
       ) as max_salary,
       max(salary) over (
           rows between unbounded preceding and unbounded following
       ) - salary as gap_from_max
from programmers;

select programmer_name, course, course_fee,
       avg(course_fee) over (
           order by course_fee
           rows between 2 preceding and 2 following
       ) as centered_5_avg
from studies;

select programmer_name, developed_in, development_cost, sold,
       min(development_cost) over (
           partition by developed_in
           order by sold
           rows between unbounded preceding and current row
       ) as running_min_devcost
from software;

with revenue as (
    select programmer_name,
           software_cost * sold as total_revenue
    from software
)
select programmer_name, total_revenue,
       sum(total_revenue) over (
           order by total_revenue
           rows between unbounded preceding and current row
       ) as running_total,
       round(
           total_revenue * 100.0 /
           sum(total_revenue) over (
               rows between unbounded preceding and unbounded following
           ), 2
       ) as pct_of_grand_total
from revenue;

select programmer_name, sold,
       software_cost * sold - development_cost as profit,
       sum(software_cost * sold - development_cost) over (
           order by sold
           rows between 2 preceding and current row
       ) as rolling_3_profit
from software
order by sold;

with rollingavg as (
    select programmer_name, salary,
           avg(salary) over (
               order by salary
               rows between 3 preceding and 1 preceding
           ) as prev_3_avg
    from programmers
)
select programmer_name, salary, prev_3_avg,
       case
           when salary > prev_3_avg * 1.2
           then 'spike' else 'normal'
       end as status
from rollingavg;

with running as (
    select programmer_name, doj, salary,
           avg(salary) over (
               order by doj
               rows between unbounded preceding and current row
           ) as running_avg
    from programmers
)
select programmer_name, doj, salary, running_avg,
       running_avg - lag(running_avg) over (order by doj) as avg_change
from running;

with movavg as (
    select programmer_name, institute, course_fee,
           avg(course_fee) over (
               partition by institute
               order by course_fee
               rows between 2 preceding and 2 following
           ) as centered_avg
    from studies
)
select * from movavg
where course_fee > centered_avg;


select programmer_name, salary,
       lag(salary) over (order by salary) as prev_salary
from programmers;

select programmer_name, doj, salary,
       lag(salary) over (order by doj) as prev_salary,
       salary - lag(salary) over (order by doj) as salary_diff
from programmers;

select programmer_name, salary,
       lag(salary, 1, 0) over (order by salary) as prev_salary
from programmers;

select programmer_name, salary,
       lag(salary, 2) over (order by salary) as two_before_salary
from programmers;

with salarylag as (
    select programmer_name, doj, salary,
           lag(salary) over (order by doj) as prev_salary
    from programmers
)
select programmer_name, doj, salary, prev_salary
from salarylag
where salary < prev_salary;

with lagged as (
    select programmer_name, course_fee,
           lag(course_fee) over (order by course_fee) as prev_fee
    from studies
)
select programmer_name, course_fee, prev_fee,
       case
           when course_fee > prev_fee then 'up'
           when course_fee < prev_fee then 'down'
           when course_fee = prev_fee then 'same'
           else 'n/a'
       end as direction
from lagged;

select programmer_name, primary_language, salary,
       lag(salary) over (
           partition by primary_language
           order by salary
       ) as prev_in_language,
       salary - lag(salary) over (
           partition by primary_language
           order by salary
       ) as diff_within_language
from programmers;

lead(column, offset, default)
over (partition by ... order by ...);

select programmer_name, salary,
       lead(salary) over (order by salary) as next_salary
from programmers;

select programmer_name, salary,
       lead(salary) over (order by salary) as next_salary,
       lead(salary) over (order by salary) - salary as gap_to_next
from programmers;

select programmer_name, software_name, sold,
       lead(sold, 2) over (order by sold) as sold_2_ahead
from software;

select programmer_name, doj,
       lead(programmer_name, 1, 'no next') over (order by doj) as next_to_join
from programmers;

select programmer_name, course_fee,
       lead(course_fee) over (order by course_fee) as next_fee,
       case
           when lead(course_fee) over (order by course_fee) - course_fee > 5000
           then 'big jump' else 'normal'
       end as jump_status
from studies
order by course_fee;

select programmer_name, developed_in, software_cost,
       lead(software_cost) over (
           partition by developed_in
           order by software_cost
       ) as next_cost_same_lang
from software;

with neighbors as (
    select programmer_name, salary,
           lag(salary) over (order by salary) as prev_salary,
           lead(salary) over (order by salary) as next_salary
    from programmers
)
select programmer_name, salary, prev_salary, next_salary
from neighbors
where salary > prev_salary and salary < next_salary;

with rollingavg as (
    select programmer_name, salary,
           avg(salary) over (
               order by salary
               rows between 3 preceding and 1 preceding
           ) as prev_3_avg
    from programmers
)
select programmer_name, salary, prev_3_avg,
       round(salary - prev_3_avg, 2) as diff_from_prev_avg
from rollingavg;

select programmer_name, software_name, development_cost,
       lag(development_cost) over (
           order by development_cost
       ) as prev_dev_cost,
       lead(development_cost) over (
           order by development_cost
       ) as next_dev_cost
from software
order by development_cost;

with gaps as (
    select programmer_name, salary,
           lead(salary) over (order by salary) - salary as gap_to_next
    from programmers
)
select programmer_name, salary, gap_to_next
from gaps
where gap_to_next = (select max(gap_to_next) from gaps);

with lagged as (
    select programmer_name, doj, salary,
           lag(salary) over (order by doj) as prev_salary
    from programmers
)
select programmer_name, doj, salary, prev_salary,
       case
           when prev_salary is null then null
           else round((salary - prev_salary) * 100.0 / prev_salary, 2)
       end as salary_growth_pct
from lagged
order by doj;

with nb as (
    select programmer_name, salary,
           lag(salary) over (order by salary) as prev_s,
           lead(salary) over (order by salary) as next_s
    from programmers
)
select programmer_name, salary
from nb
where salary < prev_s and salary < next_s;

with fullcalc as (
    select programmer_name, salary,
           avg(salary) over (
               order by salary
               rows between 2 preceding and 2 following
           ) as rolling_5_avg,
           lag(salary) over (order by salary) as prev_s,
           lead(salary) over (order by salary) as next_s
    from programmers
)
select programmer_name, salary,
       round(rolling_5_avg, 2) as rolling_5_avg,
       prev_s, next_s,
       case
           when salary > rolling_5_avg then 'above'
           when salary < rolling_5_avg then 'below'
           else 'at'
       end as position
from fullcalc;

select programmer_name, developed_in, sold,
       lag(sold) over (
           partition by developed_in
           order by sold
       ) as prev_sold,
       lead(sold) over (
           partition by developed_in
           order by sold
       ) as next_sold,
       round(
           (
               coalesce(
                   lag(sold) over (
                       partition by developed_in
                       order by sold
                   ), sold
               )
               + sold
               + coalesce(
                   lead(sold) over (
                       partition by developed_in
                       order by sold
                   ), sold
               )
           ) / 3.0, 2
       ) as neighbor_avg
from software;

with rankedfees as (
    select s.programmer_name, p.doj, s.course_fee,
           lag(s.course_fee) over (order by p.doj) as prev_fee,
           lag(s.programmer_name) over (order by p.doj) as prev_name
    from studies s
    join programmers p
      on s.programmer_name = p.programmer_name
)
select prev_name as earlier_programmer,
       programmer_name as later_programmer,
       prev_fee as earlier_fee,
       course_fee as later_fee
from rankedfees
where course_fee > prev_fee;

with laglead as (
    select programmer_name, salary,
           lag(salary, 1, salary) over (order by salary) as lag1,
           lead(salary, 1, salary) over (order by salary) as lead1
    from programmers
)
select programmer_name, salary,
       lag1, lead1,
       round(
           ((salary - lag1) * 2.0 + (lead1 - salary) * 1.0) / 3.0,
           2
       ) as weighted_velocity
from laglead
order by salary;

