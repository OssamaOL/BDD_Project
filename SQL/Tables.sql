CREATE DATABASE ynov_air;
USE ynov_air;

-- Passengers table
CREATE TABLE passengers (
    id_passenger INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(50)
);

-- Flights table
CREATE TABLE flights (
    id_flight INT AUTO_INCREMENT PRIMARY KEY,
    flight_number VARCHAR(20),
    airline VARCHAR(100),
    departure_airport VARCHAR(100),
    arrival_airport VARCHAR(100),
    departure_time DATETIME,
    arrival_time DATETIME,
    total_seats INT,
    base_price DECIMAL(10,2)
);

-- Reservations table
CREATE TABLE reservations (
    id_reservation INT AUTO_INCREMENT PRIMARY KEY,
    booking_reference VARCHAR(20),
    id_passenger INT,
    id_flight INT,
    total_price DECIMAL(10,2),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_passenger) REFERENCES passengers(id_passenger) ON DELETE CASCADE,
    FOREIGN KEY (id_flight) REFERENCES flights(id_flight) ON DELETE CASCADE
);

-- Baggage table (beginner feature)
create table baggage (
    id_baggage INT AUTO_INCREMENT PRIMARY KEY,
    tracking_number VARCHAR(30) UNIQUE,
    reservation_id INT,
    weight_kg DECIMAL(5,2),
    baggage_type ENUM('CARRY_ON','CHECKED','OVERSIZED') DEFAULT 'CHECKED',
    fee DECIMAL(6,2) DEFAULT 0.00,
    status ENUM('CHECKED_IN','IN_TRANSIT','DELIVERED','LOST','CANCELLED') DEFAULT 'CHECKED_IN',
    created_at datetime default current_timestamp,
    foreign key  (reservation_id) references reservations(id_reservation) on delete cascade
);
