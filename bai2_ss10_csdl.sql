-- Bài 2
CREATE DATABASE bai2_ss10;

USE bai2_ss10;

-- 1. Tạo script giả lập
CREATE TABLE Patients (
	patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(30),
    age INT,
    phone VARCHAR(15) NOT NULL
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 500000 DO
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
SET i = i + 1;
END WHILE;
END / /
DELIMITER ;

-- Gọi procedure đề nạp dữ liệu
CALL SeedPatients();

-- 2. Đo lường tốc độ truy vấn
-- Thực hiện câu lệnh SELECT tìm kiếm theo Phone trước khi đánh Index

EXPLAIN SELECT *
FROM Patients
WHERE phone = '0123456789';

-- Thực hiện câu lệnh SELECT tìm kiếm theo Phone sau khi đánh Index
CREATE INDEX tim_kiem_phone ON Patients (phone);

EXPLAIN SELECT *
FROM Patients
WHERE phone = '0123456789';

-- Đo lường tốc độ ghi: Viết script thực hiện INSERT 1.000 dòng liên tục 
-- khi bảng có Index và khi không có Index để so sánh thời gian thực thi.
DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 1000 DO
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
SET i = i + 1;
END WHILE;
END / /
DELIMITER ;

-- Gọi procedure đề nạp dữ liệu
CALL SeedPatients();