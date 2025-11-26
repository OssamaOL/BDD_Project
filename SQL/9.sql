-- 9
SELECT f.departure_airport, f.arrival_airport, sum(r.total_price) AS revenue
from flights f
join reservations r on f.id_flight = r.id_flight
group by f.departure_airport, f.arrival_airport
order by revenue desc
limit 10;
