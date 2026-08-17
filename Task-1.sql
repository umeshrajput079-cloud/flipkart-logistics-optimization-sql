# Task 1: Data Cleaning & Preparation

-- ● Identify and delete duplicate Order_ID records. 

use sql_project ; 
select * from orders ;

select order_id, count(*) 
from orders
group by order_id
having count(*) > 1; 


-- ● Replace null Traffic_Delay_Min with the average delay for that route

set sql_safe_updates = 0 ;
update routes
set traffic_delay_min = average_travel_time_min 
where traffic_delay_min is null;


-- ● Convert all date columns into YYYY-MM-DD format using SQL functions. 

select
    date_format(order_date, '%Y-%m-%d') as order_date,
    date_format(expected_delivery_date, '%Y-%m-%d') as expected_delivery_date,
    date_format(actual_delivery_date, '%Y-%m-%d') as actual_delivery_date
from orders;


-- ● Ensure that no Actual_Delivery_Date is before Order_Date (flag such records). 

select
    order_id,
    order_date,
    actual_delivery_date,
    case 
        when actual_delivery_date < order_date then 'invalid'
        else 'valid'
    end as status
from orders;




