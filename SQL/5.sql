-- 5
select airline, count(*) as total_flights
from flights
group by airline
order by total_flights DESC
LIMIT 5;
