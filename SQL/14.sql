-- 14
select b.tracking_number, p.first_name, p.last_name, b.status
from baggage b
join reservations r on b.reservation_id = r.id_reservation
join passengers p on r.id_passenger = p.id_passenger
where b.status = 'IN_TRANSIT';
