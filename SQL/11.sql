-- 11
select f.flight_number, count(r.id_reservation) as booked_seats, f.total_seats,
       (count(r.id_reservation) / f.total_seats) * 100 as fill_rate_percent
from flights f
LEFT JOIN reservations r on f.id_flight = r.id_flight
group by f.id_flight;
