CREATE DATABASE CINE_MAGIC;

USE CINE_MAGIC;

CREATE TABLE movies(
	movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0 CHECK(age_restriction IN (0,13,16,18) )
);

CREATE TABLE rooms(
	room_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active' CHECK(status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes(
	showtime_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price INT NOT NULL CHECK(ticket_price >= 0),
    
    FOREIGN KEY(movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY(room_id) REFERENCES rooms(room_id)
);

CREATE TABLE bookings(
	booking_id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATE NOT NULL,
    
    FOREIGN KEY(showtime_id) REFERENCES showtimes(showtime_id)
);