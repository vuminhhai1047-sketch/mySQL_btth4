CREATE DATABASE btth4;
USE btth4;


CREATE TABLE teachers (
    id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);


CREATE TABLE courses (
    id VARCHAR(5) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id VARCHAR(5),
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);


CREATE TABLE students (
    id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10)
);


CREATE TABLE enrollments (
    id VARCHAR(5) PRIMARY KEY,
    student_id VARCHAR(5),
    course_id VARCHAR(5),
    date DATE,
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);





INSERT INTO teachers VALUES
('T01', 'Nguyen Van A', 1000),
('T02', 'Tran Thi B', 1200),
('T03', 'Le Van C', 1100);




INSERT INTO courses VALUES
('C01', 'IT Python', 'T01', 3, 500),
('C02', 'IT SQL', 'T01', 3, 600),
('C03', 'IT Web', 'T02', 4, 700),
('C04', 'Marketing Basics', 'T03', 2, 400),
('C05', 'Design UI', 'T02', 3, 550),
('C06', 'Soft Skills', NULL, 2, 300); 





INSERT INTO students VALUES
('S01', 'Nguyen Van 1', '2000-01-01', 'Male'),
('S02', 'Nguyen Van 2', '2000-02-02', 'Male'),
('S03', 'Nguyen Van 3', '2000-03-03', 'Female'),
('S04', 'Nguyen Van 4', '2000-04-04', 'Female'),
('S05', 'Nguyen Van 5', '2000-05-05', 'Male'),
('S06', 'Nguyen Van 6', '2000-06-06', 'Female'),
('S07', 'Nguyen Van 7', '2000-07-07', 'Male'),
('S08', 'Nguyen Van 8', '2000-08-08', 'Female'),
('S09', 'Nguyen Van 9', '2000-09-09', 'Male'),
('S10', 'Nguyen Van 10', '2000-10-10', 'Female');






INSERT INTO enrollments VALUES
('E01','S01','C01','2024-01-01',8),
('E02','S02','C01','2024-01-02',7),
('E03','S03','C02','2024-01-03',9),
('E04','S04','C02','2024-01-04',6),
('E05','S05','C03','2024-01-05',8),
('E06','S06','C03','2024-01-06',7),
('E07','S07','C04','2024-01-07',9),
('E08','S08','C04','2024-01-08',5),
('E09','S09','C05','2024-01-09',8),
('E10','S10','C05','2024-01-10',7),
('E11','S01','C03','2024-01-11',6),
('E12','S02','C04','2024-01-12',8),
('E13','S03','C05','2024-01-13',9),
('E14','S04','C01','2024-01-14',NULL), 
('E15','S05','C02','2024-01-15',NULL); 





UPDATE teachers
SET salary = salary * 1.1
WHERE id IN (
    SELECT DISTINCT teacher_id
    FROM courses
    WHERE course_name LIKE '%IT%'
);








