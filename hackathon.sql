DROP DATABASE Hackathon;

-- PHẦN 1 TẠO CSDL VÀ CÁC BẢNG
-- 1.TẠO 4 BẢNG
CREATE DATABASE Hackathon;
USE Hackathon;

CREATE TABLE Guests(
guest_id VARCHAR(5) PRIMARY KEY ,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE RoomTypes(
type_id VARCHAR(5) PRIMARY KEY ,
type_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Rooms(
room_id VARCHAR(5) PRIMARY KEY ,
room_name VARCHAR(100) NOT NULL UNIQUE,
type_id VARCHAR(5),
FOREIGN KEY (type_id) REFERENCES RoomTypes(type_id),
price_per_night DECIMAL(10,2),
capacity INT
);

CREATE TABLE Reservations(
reservation_id INT PRIMARY KEY AUTO_INCREMENT,
guest_id VARCHAR(5) NOT NULL,
FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
room_id VARCHAR(5) NOT NULL,
FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
status VARCHAR(20) NOT NULL,
check_in_date DATE NOT NULL
);

-- 2. THÊM DỮ LIỆU VÀO 4 BẢNG ĐÃ TẠO 

INSERT INTO Guests(guest_id,full_name,email,phone)
VALUES 
('G01','Lê Văn Tám','tam.lv@gmail.com','0901111111'),
('G02','Bùi Thị Lan','lan.bt@gmail.com','0902222222'),
('G03','Đỗ Hữu Trọng','trong.dh@gmail.com','0903333333'),
('G04','Lý Thanh Hà','ha.lt@gmail.com','0904444444'),
('G05','Trương Vĩnh Ký','ky.tv@gmail.com','0905555555');

INSERT INTO RoomTypes(type_id,type_name)
VALUES
('T01','Standard'),
('T02','Superior'),
('T03','Deluxe'),
('T04','Suite');

INSERT INTO Rooms(room_id,room_name,type_id,price_per_night,capacity)
VALUES 
('R01','Phòng 101','T01',500000.00,2),
('R02','Phòng 102','T01',500000.00,2),
('R03','Phòng 201','T02',800000.00,2),
('R04','Phòng 301','T03',1200000.00,3),
('R05','Phòng 401','T04',2500000.00,4);

INSERT INTO Reservations(guest_id,room_id,status,check_in_date)
VALUES
('G01','R01','Booked','2025-10-01'),
('G02','R03','Checked-in','2025-10-02'),
('G01','R02','Checked-in','2025-10-03'),
('G04','R05','Cancelled','2025-10-04'),
('G05','R01','Booked','2025-10-05');

-- 3. TĂNG CAPACITY THÊM 2 NGƯỜI VÀ GIÁ MỖI ĐÊM THÊM 5% CHO PHÒNG 401

UPDATE Rooms SET capacity=capacity+2 WHERE room_id='R05';
UPDATE Rooms SET price_per_night=price_per_night*1.05 WHERE room_id='R05';

-- 4. CẬP NHẬT SỐ ĐIỆN THOẠI CỦA KHÁCH HÀNG CÓ ID G03 THÀNH 0999999999

UPDATE Guests SET phone='0999999999' WHERE guest_id='G03';

-- 5. XÓA TẤT CẢ CÁC BẢN GHI ĐẶT PHÒNG CÓ TRẠNG THÁI LÀ 'CANCELLED' VÀ CHECKIN TRƯỚC NGÀY 10-3-2025

DELETE FROM Reservations WHERE status='Cancelled' AND check_in_date < '2025-10-3' ;


-- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN

-- 6. LIỆT KÊ CÁC PHÒNG GỒM room_id,room_name,price_per_night CÓ GIÁ MỖI ĐÊM TỪ 800000 ĐẾN 20000000 VÀ CÓ SỨC CHỨA LỚN HƠN 2

SELECT room_id,room_name,price_per_night FROM Rooms WHERE price_per_night BETWEEN 800000 AND 2000000;

-- 7. LẤY THÔNG TIN full_name,email CỦA NHỮNG KHÁCH HÀNG CÓ HỌ LÀ LÊ 

SELECT full_name, email FROM Guests WHERE full_name LIKE 'Lê%';

-- 8. HIỂN THỊ DANH SÁCH CÁC LƯỢT ĐẶT PHÒNG GỒM reservation_id,guest_id,check_in_date SẮP XẾP THEO NGÀY CHECK IN GIẢM DẦN

SELECT reservation_id, guest_id, check_in_date FROM Reservations ORDER BY check_in_date DESC;

-- 9. LẤY RA 3 PHÒNG CÓ GIÁ ĐẮT NHẤT TRONG KHÁCH SẠN
SELECT room_name,price_per_night FROM Rooms ORDER BY price_per_night DESC LIMIT 3;

-- 10. HIỂN THỊ DANH SÁCH room_name,capacity TỪ BẢNG ROOM BỎ QUA 2 PHÒNG ĐẦU TIÊN VÀ LẤY 2 PHÒNG TIẾP THEO

SELECT room_name, capacity FROM Rooms  LIMIT 2 OFFSET 2;

-- PHẦN 3: TRUY VẤN DỮ LIỆU NÂNG CAO 

-- 11. HIỂN THỊ DANH SÁCH GỒM: reservation_id,full_name,room_name VÀ check_in_date CHỈ LẤY ĐƠN ĐẶT CÓ TRẠNG THÁI 'Booked'

SELECT r.reservation_id,g.full_name,ro.room_name,r.check_in_date
FROM Reservations r
INNER JOIN Guests g ON r.guest_id=g.guest_id 
JOIN Rooms ro ON r.room_id=ro.room_id
WHERE r.status='Booked'
;

-- 12.LIỆT KÊ TẤT CẢ CÁC LOẠI PHÒNG VÀ TÊN PHÒNG THUỘC LOẠI ĐÓ HIỂN THỊ CẢ NHỮNG LOẠI PHÒNG CHƯA CÓ PHÒNG NÀO

SELECT type_name, room_name 
FROM RoomTypes rt
LEFT JOIN Rooms ro ON rt.type_id=ro.type_id;

-- 13 TÍNH TỔNG SỐ LƯỢT ĐẶT PHÒNG THEO TỪNG TRẠNG THÁI STATUS 

SELECT status, COUNT(status) AS Total_Reservations FROM Reservations GROUP BY status;

-- 14. THỐNG KÊ SỐ LƯỢNG PHÒNG MÀ MỖI KHÁC HÀNG ĐÃ ĐẶT, CHỈ HIỂN THỊ TÊN KHÁCH HÀNG CÓ TỪ 2 LƯỢT ĐẶT TRỞ LÊN.


SELECT g.full_name,COUNT(r.room_id) AS Total_Booked
FROM Guests g 
INNER JOIN Reservations r ON g.guest_id = r.guest_id
GROUP BY g.full_name
HAVING COUNT(r.room_id) >= 2;


-- 15. LẤY THÔNG TIN CHI TIẾT CÁC PHÒNG (room_id,room_name,price_per_night) CÓ GIÁ MỖI ĐÊM NHỎ HƠN GIÁ TRUNG BÌNH CỦA TẤT CẢ CÁC PHÒNG TRONG KHÁCH SẠN

SELECT room_id,room_name,price_per_night FROM ROOMS WHERE price_per_night > (SELECT AVG(price_per_night) FROM Rooms);

-- 16. HIỂN THỊ full_name VÀ phone CỦA NHỮNG KHÁCH HÀNG ĐÃ TỪNG ĐẶT 'PHÒNG 101'

SELECT g.full_name,g.phone,ro.room_name AS Phong_da_dat
FROM Reservations r
INNER JOIN Guests g ON r.guest_id=g.guest_id
JOIN Rooms ro ON r.room_id=ro.room_id
WHERE ro.room_name='Phòng 101';