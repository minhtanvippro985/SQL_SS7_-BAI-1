CREATE DATABASE SchoolManagement;
USE SchoolManagement;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    instructor_id INT NOT NULL
);

INSERT INTO Courses (title, price, instructor_id) VALUES 
('Lập trình C cơ bản', 500.00, 1),
('Kế toán doanh nghiệp', 1000.00, 5),
('Marketing Online', 1000.00, 2),
('Excel nâng cao', 500.00, 3),
('Phân tích tài chính', 1500.00, 5),
('Kiểm toán nội bộ', 2000.00, 5);


SELECT title, price 
FROM Courses 
WHERE price IN (
SELECT price 
FROM Courses 
WHERE instructor_id = 5);

-- dùng IN có thể trả về nhiều giá trị , dùng '=' chỉ  