select
date_trunc('month', order_date) AS month,
SUM(amount) filter(where status = 'completed' and currency = 'USD') as total_revenue
from orders
group by month
order by month
