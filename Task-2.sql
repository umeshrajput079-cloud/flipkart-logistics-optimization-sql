# Task 2: Delivery Delay Analysis

-- ● Calculate delivery delay (in days) for each order.

select order_id,
datediff(actual_delivery_date, expected_delivery_date) as delay_days
from orders ;


-- ● Find Top 10 delayed routes based on average delay days.

select
    route_id,
    avg(datediff(actual_delivery_date, expected_delivery_date)) as avg_delay_days
from orders
group by route_id
order by avg_delay_days desc
limit 10;


-- ● Use window functions to rank all orders by delay within each warehouse. 

select
    order_id,
    warehouse_id,
    route_id,
    datediff(actual_delivery_date, expected_delivery_date) as delay_days,
   rank() over (partition by warehouse_id order by datediff(actual_delivery_date, expected_delivery_date) desc) as rank_no
from  orders;