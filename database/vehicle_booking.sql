
-- Vehicle Pre-Booking Application Database

CREATE DATABASE vehicle_booking_app;

USE vehicle_booking_app;

-- Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- Vehicles Table
CREATE TABLE vehicles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type ENUM('car', 'van', 'bike') NOT NULL,
    available_count INT DEFAULT 0
);

-- Insert Vehicle Details
INSERT INTO vehicles (type, available_count)
VALUES
('car', 5),
('van', 3),
('bike', 8);

-- Bookings Table
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    vehicle_type ENUM('car', 'van', 'bike'),
    booking_date DATE,
    booking_time TIME,
    status VARCHAR(20) DEFAULT 'confirmed',
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Display Records
SELECT * FROM users;
SELECT * FROM vehicles;
SELECT * FROM bookings;
