USE college;

CREATE TABLE marks (
    mark_id INT AUTO_INCREMENT PRIMARY KEY,
    students_id BIGINT UNSIGNED,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (students_id)
    REFERENCES students(students_id)
);

INSERT INTO marks (students_id, subject, marks)
VALUES
(1, 'English', 85),
(1, 'Math', 89),
(1, 'Science', 92),
(2, 'English', 80),
(2, 'Math', 75),
(2, 'Science', 78),
(3, 'English', 72),
(3, 'Math', 70),
(3, 'Science', 74);


SELECT * FROM students;

SELECT * FROM marks;