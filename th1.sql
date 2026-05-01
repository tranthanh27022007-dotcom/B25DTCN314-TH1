DROP DATABASE IF EXISTS edu_pro;
CREATE DATABASE edu_pro;
USE edu_pro;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Nam', 'Nữ', 'Khác')
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT,
    tuition_fee DECIMAL(10,2),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyễn Văn IT A', 10000000),
('Trần Thị IT B', 12000000),
('Lê Văn C', 9000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('Lập trình C', 1, 3, 3000000),
('Java cơ bản', 1, 4, 4000000),
('Web Frontend', 2, 3, 3500000),
('Cơ sở dữ liệu', 2, 3, 3200000),
('Kỹ năng mềm', 3, 2, 2000000),
('AI nhập môn', NULL, 4, 5000000);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Nguyễn Văn A', '2000-01-01', 'Nam'),
('Trần Thị B', '2001-02-02', 'Nữ'),
('Lê Văn C', '2000-03-03', 'Nam'),
('Phạm Thị D', '2002-04-04', 'Nữ'),
('Hoàng Văn E', '2001-05-05', 'Nam'),
('Vũ Thị F', '2000-06-06', 'Nữ'),
('Đặng Văn G', '2002-07-07', 'Nam'),
('Bùi Thị H', '2001-08-08', 'Nữ'),
('Đỗ Văn I', '2000-09-09', 'Nam'),
('Ngô Thị K', '2002-10-10', 'Nữ');

INSERT INTO enrollments (student_id, course_id, enroll_date, score) VALUES
(1,1,'2024-01-01',8.5),
(2,1,'2024-01-02',7.0),
(3,2,'2024-01-03',9.0),
(4,2,'2024-01-04',NULL),
(5,3,'2024-01-05',6.5),
(6,3,'2024-01-06',8.0),
(7,4,'2024-01-07',7.5),
(8,4,'2024-01-08',NULL),
(9,5,'2024-01-09',9.2),
(10,5,'2024-01-10',8.8),
(1,6,'2024-01-11',7.7),
(2,6,'2024-01-12',6.9),
(3,3,'2024-01-13',8.3),
(4,1,'2024-01-14',7.1),
(5,2,'2024-01-15',9.5);

UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';

SELECT * FROM teachers;
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;