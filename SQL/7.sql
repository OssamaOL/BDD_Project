-- 7
select f.airline, f.departure_airport, f.arrival_airport, SUM(r.total_price) AS total_revenue
from flights f
join reservations r on f.id_flight = r.id_flight
group by f.airline, f.departure_airport, f.arrival_airport
order by total_revenue DESC;
