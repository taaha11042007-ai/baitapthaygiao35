CREATE DATABASE BAITAPTHAYGIAA355;
USE BAITAPTHAYGIAA355;
CREATE DATABASE BAITAPTHAYGIAO2;
USE BAITAPTHAYGIAO2;

CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL CHECK (max_seats > 0),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 13),
('Fast & Furious 11', 140, 16),
('Doraemon Movie 2026', 100, 0),
('The Nun 3', 120, 18);

INSERT INTO rooms (name, max_seats, status) VALUES
('Phòng 1', 100, 'active'),
('Phòng 2', 80, 'active'),
('Phòng 3', 120, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-02 09:00:00', 80000),
(2, 1, '2026-05-02 13:00:00', 90000),
(3, 2, '2026-05-02 10:00:00', 70000),
(4, 2, '2026-05-02 20:00:00', 100000),
(1, 2, '2026-05-03 15:00:00', 85000);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyen Van A', '0901111111'),
(1, 'Tran Thi B', '0902222222'),
(2, 'Le Van C', '0903333333'),
(2, 'Pham Thi D', '0904444444'),
(3, 'Hoang Van E', '0905555555'),
(3, 'Do Thi F', '0906666666'),
(4, 'Nguyen Van G', '0907777777'),
(4, 'Tran Thi H', '0908888888'),
(5, 'Le Van I', '0909999999'),
(5, 'Pham Thi K', '0910000000');

UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE phone = '0987654321';

DELETE b
FROM bookings b
JOIN showtimes s ON b.showtime_id = s.id
WHERE s.movie_id = 3;

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE id = 3;
SELECT *
FROM movies
WHERE duration_minutes BETWEEN 90 AND 120;

SELECT *
FROM bookings
WHERE showtime_id = 2
ORDER BY booking_date DESC;

SELECT *
FROM movies
WHERE age_restriction = 18 OR duration_minutes > 150;

SELECT *
FROM showtimes
WHERE ticket_price > 100000
AND MONTH(show_time) = MONTH(CURRENT_DATE())
AND YEAR(show_time) = YEAR(CURRENT_DATE());