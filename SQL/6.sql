-- 6
select p.first_name, p.last_name, f.flight_number, f.departure_airport, f.arrival_airport, f.departure_time, f.arrival_time
from passengers p
join reservations r on p.id_passenger = r.id_passenger
join flights f on r.id_flight = f.id_flight
where p.id_passenger = 1
order by f.departure_time;
