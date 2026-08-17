# Task 3: Route Optimization Insights

-- ● For each route, calculate: 
-- ○ Average delivery time (in days). 
-- ○ Average traffic delay. 
-- ○ Distance-to-time efficiency ratio: Distance_KM / Average_Travel_Time_Min. 

select 
    route_id,
    avg(datediff(actual_delivery_date, order_date)) as avg_delivery_days
from orders 
group by route_id ;

select route_id , round(avg(traffic_delay_min) ,2) as avg_tarrffic_delay
from routes
group by route_id ;

 select route_id , sum(distance_km) / sum(average_travel_time_min) as ratio
 from routes 
 group by route_id ;
 
 
 -- ● Identify 3 routes with the worst efficiency ratio.
 
 select 
	route_id,
    start_location,
    end_location,
    distance_KM,
    average_travel_time_min,
    (distance_KM * 1.0 / average_travel_time_min) as efficiency_ratio
from routes
order by efficiency_ratio asc
limit 3;

-- ● Find routes with >20% delayed shipments. 

select
    route_id,
    count(*) as total_shipments,
    sum(case
            when actual_delivery_date > expected_delivery_date then 1 
            else 0 
        end) as delayed_shipments,
    (sum(case 
            when actual_delivery_date > expected_delivery_date then 1 
            else 0 
        end) * 100.0 / count(*)) as delay_percentage
from orders
group by route_id 
having delay_percentage > 20;

 
 
 