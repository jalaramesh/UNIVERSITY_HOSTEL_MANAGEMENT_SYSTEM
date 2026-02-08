CREATE DATABASE hostel_management;
USE hostel_management;

CREATE TABLE student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10),
    capacity INT
);

CREATE TABLE allocation (
    allocation_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    room_id INT,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);

INSERT INTO student (name, department)
VALUES
('Rahul', 'CSE'),
('Anita', 'ECE'),
('Suresh', 'MECH');

INSERT INTO room (room_number, capacity)
VALUES
('A101', 2),
('A102', 2),
('B201', 3);

INSERT INTO allocation (student_id, room_id)
VALUES
(1,1),
(2,2);

CREATE VIEW hostel_allocation_view AS
SELECT
s.student_id,
s.name,
s.department,
r.room_number,
r.capacity
FROM student s
JOIN allocation a ON s.student_id = a.student_id
JOIN room r ON a.room_id = r.room_id;

SELECT * FROM student;
SELECT * FROM room;
SELECT * FROM allocation;
SELECT * FROM hostel_allocation_view;