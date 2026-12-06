USE college;

CREATE TABLE mm_students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);

CREATE TABLE mm_courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE mm_student_courses (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id)
        REFERENCES mm_students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES mm_courses(course_id)
);

INSERT INTO mm_students VALUES
(1, 'Simran'),
(2, 'Rahul'),
(3, 'Amit');

INSERT INTO mm_courses VALUES
(101, 'Python'),
(102, 'SQL'),
(103, 'Java');

INSERT INTO mm_student_courses VALUES
(1, 101),
(1, 102),
(2, 101),
(2, 103),
(3, 102);

SELECT
    s.student_name,
    c.course_name
FROM mm_student_courses sc
JOIN mm_students s
ON sc.student_id = s.student_id
JOIN mm_courses c
ON sc.course_id = c.course_id;


SELECT * FROM mm_students;
SELECT * FROM mm_courses;
SELECT * FROM mm_student_courses;


SELECT c.course_name
FROM mm_student_courses sc
JOIN mm_students s
ON sc.student_id = s.student_id
JOIN mm_courses c
ON sc.course_id = c.course_id
WHERE s.student_name = 'Simran';



SELECT
    s.student_name,
    COUNT(sc.course_id) AS total_courses
FROM mm_students s
LEFT JOIN mm_student_courses sc
ON s.student_id = sc.student_id
GROUP BY s.student_id, s.student_name;