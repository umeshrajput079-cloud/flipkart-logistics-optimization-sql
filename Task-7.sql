# Task 7: Advanced KPI Reporting

-- Calculate KPIs using SQL queries: 
-- Average Delivery Delay per Region (Start_Location). 

select 
    r.start_location as region,
    avg(datediff(o.actual_delivery_date, o.expected_delivery_date)) as avg_delivery_delay
from orders o
join routes r 
    on o.route_id = r.route_id
group by r.start_location;


-- On-Time Delivery % = (Total On-Time Deliveries / Total Deliveries) * 100. 

select 
    (sum(case 
            when actual_delivery_date <= expected_delivery_date then 1 
            else 0 
         end) * 100.0 / count(*)) as on_time_delivery_percentage
from orders;


-- Average Traffic Delay per Route.

select
    route_id,
    round(avg(traffic_delay_min),2) as avg_traffic_delay
from routes
group by route_id ;