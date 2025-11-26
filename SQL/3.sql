-- 3
select month(created_at) as month, sum(total_price) as total_revenue
from reservations
group by month(created_at)
order by month;
