-- 1
select flight_number, departure_airport, arrival_airport, departure_time, arrival_time
from flights
where airline = 'TestAir' 
  and date(departure_time) = '2025-12-01';
