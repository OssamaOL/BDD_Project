-- 8
SELECT 
    arrival_airport,
    COUNT(*) AS num_flights,
    SUM(total_seats - available_seats) AS total_passengers,
    AVG(total_seats - available_seats) AS avg_passengers_per_flight
FROM flights
GROUP BY arrival_airport
ORDER BY avg_passengers_per_flight DESC;