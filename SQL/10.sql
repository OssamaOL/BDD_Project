-- 10
select month(created_at) as month, count(*) as bookings
from reservations
group by month(created_at)
order by month;
