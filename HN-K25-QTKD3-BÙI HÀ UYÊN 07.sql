-- Phần 1 : Thiết kế và khởi tạo CSDL 
-- Câu 1 : Tạo CSDL và các bảng 
CREATE DATABASE HotelDB;
USE HotelDB;

CREATE TABLE Guest ( 
guest_id INT AUTO_INCREMENT PRIMARY KEY,
guest_name VARCHAR (100) NOT NULL,
birthday DATE ,
gender VARCHAR(10),
phone VARCHAR(15)
);

CREATE TABLE Rooms (
room_id INT AUTO_INCREMENT PRIMARY KEY,
room_number VARCHAR(10),
type  VARCHAR(50),
price_per_night DECIMAL(10, 2)
);

CREATE TABLE Bookings (
booking_id INT AUTO_INCREMENT PRIMARY KEY,
guest_id INT, 
room_id INT,
check_in_date DATE,
check_out_date DATE,
FOREIGN KEY (guest_id) REFERENCES Guest(guest_id),
FOREIGN KEY (room_id) REFERENCES Room(room_id)
);
 
 -- Câu 2 : Thêm dữ liệu 
 
 INSERT INTO Guest (guest_id , guest_name , birthday , gender , phone) VALUES
('Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
('Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
('Le Van Cuong', '1988-08-08', 'Nam', '0903333333'),
('Pham Thi Dung', '1992-02-02', 'Nu', '0904444444'),
('Hoang Van Em', '2000-10-10', 'Nam', '0905555555'),
('Do Thi Hoa', '1998-12-12', 'Nu', '0906666666'),
('Vu Van Giang', '1985-03-03', 'Nam', '0907777777'),
('Bui Thi Hang', '1993-07-07', 'Nu', '0908888888'),
('Ngo Van Hung', '1991-09-09', 'Nam', '0909999999'),
('Trinh Thi Khoi', '1996-04-04', 'Nu', '0910000000');

INSERT INTO Rooms (room_id , room_number , type , price_per_night) VALUES
('101', 'Standard', 500000),
('102', 'Standard', 500000),
('201', 'Deluxe', 1000000),
('202', 'Deluxe', 1000000),
('301', 'VIP', 2000000),
('302', 'VIP', 2000000),
('401', 'Standard', 550000),
('402', 'Deluxe', 1100000),
('501', 'President', 5000000),
('103', 'Standard', 450000);

INSERT INTO Bookings (booking_id , guest_id , room_id , check_in_date , check_out_date) VALUES 
(1, 1, '2024-02-01', '2024-02-05'),
(2, 2, '2024-02-02', '2024-02-04'),
(3, 3, '2024-02-10', '2024-02-15'),
(4, 4, '2024-02-12', '2024-02-14'),
(5, 5, '2024-03-01', '2024-03-03'),
(6, 6, '2024-03-05', '2024-03-10'),
(7, 7, '2024-03-15', '2024-03-18'),
(8, 8, '2024-04-01', '2024-04-05'),
(9, 9, '2024-04-10', '2024-04-12'),
(10, 10, '2023-12-25', '2023-12-28');

-- ========================================================================
-- Phần 2 : Thao tác dữ liệu 
-- Câu 3 : Cập nhập dữ liệu 
UPDATE price_per_night 
SET price = 2500000
WHERE price_per_night = 'VIP';

UPDATE phone 
SET phone = 0999999999
WHERE phone = 'Nguyen Van An';

-- Câu 4 : Cập nhập dữ liệu 
DELETE FROM Bookings 
WHERE check_in_date = 2024-01-01;

DELETE FROM Rooms
WHERE room_number = 103;

-- ========================================================================
-- Phần 3 : Truy vấn dữ liệu 
-- Câu 5 : Truy vấn cơ bản 
SELECT * FROM Rooms WHERE type = 'Deluxe';

SELECT * FROM Guest WHERE gender = 'Nam';

SELECT * FROM Rooms WHERE price_per_night > 1000000 ;

SELECT * FROM Guest WHERE guest_name = 'Hoa';

SELECT * FROM Bookings ORDER BY booking_id DESC LIMIT 5 ;

-- Câu 6 : Truy vấn nhiều bảng 
SELECT g.guest_name , r.room_number , c.check_in_date , c.check_out_date
FROM Bookings b
JOIN Guest g ON b_guest_id = g.guest_id 
JOIN Rooms r ON b_room_id = r.room_id ;

SELECT g.guest_name, r.type, r.price_per_night
FROM Bookings b
JOIN Guests g ON b.guest_id = g.guest_id
JOIN Rooms r ON b.room_id = r.room_id
WHERE r.price_per_night > 1500000;

SELECT g.guest_name,
       DATEDIFF(b.check_out_date, b.check_in_date) AS TotalDays
FROM Bookings b
JOIN Guests g ON b.guest_id = g.guest_id;

SELECT r.room_number, g.guest_name
FROM Rooms r
JOIN Bookings b ON r.room_id = b.room_id
JOIN Guests g ON b.guest_id = g.guest_id
WHERE r.type = 'Standard';


-- Câu 7 : Truy vấn gom nhóm 
SELECT type, COUNT(*) AS total_rooms
FROM Rooms
GROUP BY type;

SELECT type, AVG(price_per_night) AS avg_price
FROM Rooms
GROUP BY type;

SELECT type, COUNT(*) AS total_rooms
FROM Rooms
GROUP BY type
HAVING COUNT(*) >= 2;


-- Câu 8 : Truy vấn lồng 
SELECT room_number, price_per_night
FROM Rooms
WHERE price_per_night = (
    SELECT MIN(price_per_night) FROM Rooms
);

SELECT *
FROM Guests
WHERE guest_id NOT IN (
    SELECT guest_id FROM Bookings
);











