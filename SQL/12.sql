-- 12
select b.tracking_number, b.weight_kg, b.baggage_type, b.status
from baggage b
join reservations r on b.reservation_id = r.id_reservation
join passengers p on r.id_passenger = p.id_passenger
where p.id_passenger = 1;
