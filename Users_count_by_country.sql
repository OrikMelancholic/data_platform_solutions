select
	country,
	COUNT(user_id) as users_count
from users 
group by country
order by users_count desc
