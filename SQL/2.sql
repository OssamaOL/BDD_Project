-- 2
select p.first_name, p.last_name, p.email, p.phone
from passengers p
join reservations r on p.id_passenger = r.id_passenger
join flights f on r.id_flight = f.id_flight
where f.flight_number = 'TS100';
