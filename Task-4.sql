# Task 4: Warehouse Performance 

-- ● Find the top 3 warehouses with the highest average processing time. 

select 
    warehouse_id, average_processing_time_min
from
    warehouses
order by average_processing_time_min desc
limit 3;

-- ● Calculate total vs. delayed shipments for each warehouse. 

select 
    warehouse_id,
    count(*) as total_shipments,
    sum(case 
            when actual_delivery_date > expected_delivery_date then 1 
            else 0 
        end) as delayed_shipments
from orders
group by warehouse_id;


-- ● Use CTEs to find bottleneck warehouses where processing time > global average. 

with global_avg as (
    select avg(average_processing_time_min) as avg_time
    from warehouses
)
select 
    warehouse_id,
    warehouse_name,
    average_processing_time_min
from warehouses, global_avg
where average_processing_time_min > avg_time;


-- ● Rank warehouses based on on-time delivery percentage. 

select
    warehouse_id,
    (sum(case 
            when actual_delivery_date <= expected_delivery_date then 1 
            else 0 
        end) * 100.0 / count(*)) as ontime_percentage,
    dense_rank() over (
        order by 
        (sum(case 
                when actual_delivery_date <= expected_delivery_date then 1 
                else 0 
            end) * 100.0 / count(*)) desc
    ) as warehouse_rank
from orders
group by warehouse_id;
 
