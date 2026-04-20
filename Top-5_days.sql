select
ORDER_DATE::DATE as DATE,
COUNT(order_id) filter(where status = 'completed') as orders_count
from orders o 
group by date
order by orders_count desc
limit 5