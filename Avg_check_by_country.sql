select 
u.country
, ROUND(AVG(o.amount),2) as avg_check
from orders o
join users u  on o.user_id = u.user_id
where status = 'completed'
group by u.country 
order by avg_check DESC