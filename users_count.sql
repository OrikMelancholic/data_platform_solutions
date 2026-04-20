WITH users_count as (select 
e.platform,
COUNT(distinct e.user_id) as users_count_by_events,
COUNT(distinct o.user_id) as users_count_by_orders
from events e
left join orders o on e.user_id = o.user_id
group by e.platform)
select 
platform,
users_count_by_events,
users_count_by_orders,
ROUND(users_count_by_orders* 100.0 / users_count_by_events ,2) as users_share
from users_count


