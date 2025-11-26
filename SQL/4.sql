-- 4
select departure_airport, count(*) as num_flights
from flights
group by  departure_airport
order by num_flights DESC
LIMIT 5;