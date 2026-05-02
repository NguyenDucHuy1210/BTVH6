	CREATE DATABASE CineMagic;
	USE CineMagic;

	CREATE TABLE movies (
		id INT AUTO_INCREMENT PRIMARY KEY, 
		title VARCHAR(50) NOT NULL, 
		duration_minutes INT NOT NULL CHECK (duration_minutes >= 0)  , 
		age_restriction INT DEFAULT 0 CHECK (age_restriction = 0 OR age_restriction = 13 OR age_restriction = 16 OR age_restriction = 18)
	);

	CREATE TABLE rooms (
		id INT AUTO_INCREMENT PRIMARY KEY, 
		name VARCHAR(50) NOT NULL, 
		max_seats INT NOT NULL CHECK (max_seats >= 0), 
		status VARCHAR(50) DEFAULT 'active' CHECK (status = 'active' OR status = 'maintenance')
	);

	CREATE TABLE showtimes (
		id INT AUTO_INCREMENT PRIMARY KEY, 
		movie_id INT, 
		FOREIGN KEY (movie_id) REFERENCES movies(id),
		room_id INT, 
		FOREIGN KEY (room_id) REFERENCES rooms(id),
		show_time DATETIME, 
		ticket_price DECIMAL(15,2) CHECK (ticket_price >=0 )
	);

	CREATE TABLE bookings (
	 id INT AUTO_INCREMENT PRIMARY KEY, 
	 showtime_id INT, 
	 FOREIGN KEY (showtime_id) REFERENCES showtimes(id),
	 customer_name VARCHAR(50) NOT NULL, 
	 phone CHAR(11) NOT NULL, 
	 booking_date DATETIME DEFAULT CURRENT_TIMESTAMP
	);
	INSERT INTO movies (id, title, duration_minutes, age_restriction)
	VALUES
	(1,'MAVERL',120,13),
	(2,'ANIME',24,16),
	(3,'FANTASY',220,18),
	(4,'MAVERL',120,13)
	;

	INSERT INTO rooms (id, name, max_seats, status)
	VALUES
	(1,'IRON MAN',30,'active'),
	(2,'NARUTO',50,'active'),
	(3,'SWORD ART ONLINE',35,'maintenance');

	INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price)
	VALUES
	(1, 1, '2026-05-01 10:00:00', 100000),
	(2, 2, '2026-05-01 14:00:00', 150000),
	(1, 1, '2026-05-02 9:00:00', 100000),
	(2, 2, '2026-05-04 11:00:00', 150000);

	INSERT INTO bookings (showtime_id, customer_name, phone, booking_date)
	VALUES 
	(1, 'TRẦN VĂN A', '0987654321','2026-05-03 10:00:00'),
	(2, 'LÊ THỊ B', '0922222222','2026-05-03 11:00:00'),
	(3, 'PHẠM VĂN C', '0933333333','2026-05-03 12:00:00'),
	(4, 'HOÀNG THỊ D', '0944444444','2026-05-03 13:00:00'),
	(4, 'VÕ VĂN E', '0955555555','2026-05-03 14:00:00'),
	(1, 'NGUYỄN VĂN F', '0966666666','2026-05-04 09:30:00'),
	(2, 'TRẦN THỊ G', '0977777777','2026-05-04 10:15:00'),
	(3, 'LÊ VĂN H', '0988888888','2026-05-04 11:45:00'),
	(4, 'PHẠM THỊ I', '0999999999','2026-05-04 13:20:00'),
	(4, 'HOÀNG VĂN K', '0900000000','2026-05-04 15:00:00');


UPDATE rooms 
SET status ='maintenance'
WHERE id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE phone ='0987654321';

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE id = 3;