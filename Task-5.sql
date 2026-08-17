# Task 5: Delivery Agent Performance 

-- ● Rank agents (per route) by on-time delivery percentage. 

select
    route_id,
    agent_id,
    agent_name,
    on_time_delivery_percentage,
    dense_rank() over (partition by route_id order by on_time_delivery_percentage desc) as dense_rank_per_route
from deliveryagents
order by route_id, dense_rank_per_route;


-- ● Find agents with on-time % < 80%. 

select 
      agent_id,
      agent_name,
      route_id,
      on_time_delivery_percentage 
from  deliveryagents
where on_time_delivery_percentage < 80
order by on_time_delivery_percentage desc ;


-- ● Compare average speed of top 5 vs bottom 5 agents using subqueries. 

select 
    (select avg(avg_speed) 
     from (
         select avg(avg_speed_KMPH) as avg_speed
         from deliveryagents
         group by agent_id
         order by avg_speed desc
         limit 5
     ) as top5) as top_5_avg_speed,

    (select avg(avg_speed) 
     from (
         select avg(avg_speed_KMPH) as avg_speed
         from deliveryagents
         group by agent_ID
         order by avg_speed asc
         limit 5
     ) as bottom5) as bottom_5_avg_speed;
     


