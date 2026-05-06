CREATE DATABASE hotel_inventory;
USE hotel_inventory;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT,
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

INSERT INTO Rooms (room_name) VALUES
('Phòng Tiêu Chuẩn'),
('Phòng Cao Cấp'),
('Phòng Suite'),
('Phòng Deluxe'),
('Phòng View Biển'),
('Phòng VIP'),
('Phòng Gia Đình'),
('Phòng Đơn');

INSERT INTO Bookings (room_id) VALUES
(1),(1),(2),(3),(3),(5),(5),(5);

select h.room_id, h.room_name from Rooms h
left join Bookings b
on h.room_id = b.room_id
where b.room_id is null