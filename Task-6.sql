# Task 6: Shipment Tracking Analytics

-- ● For each order, list the last checkpoint and time. 

select 
    order_id,
    checkpoint,
    checkpoint_time
from shipmenttracking 
where (order_id, checkpoint_time) in (
    select 
        order_id,
        max(checkpoint_time)
    from shipmenttracking
    group by order_id
) ;


-- ● Find the most common delay reasons (excluding None).

select
    delay_reason, 
    count(*) as frequency
from shipmenttracking
where delay_reason != 'none'
group by delay_reason
order by frequency desc;


-- ● Identify orders with >2 delayed checkpoints.

select
    order_id, 
    count(*) as delayed_checkpoint_count
from shipmenttracking
where delay_reason  != 'none'
group by order_id
having count(*) > 2
order by delayed_checkpoint_count desc;
