-- Week 5 Day 1: PostgreSQL setup
-- Database created in psql: school_pg
-- Connect with: \c school_pg

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name TEXT,
    score INT
);

INSERT INTO students (student_id, name, score) VALUES
(1, 'Puja', 80),
(2, 'Ravi', 45),
(3, 'Meena', 90);

SELECT * FROM students;

SELECT name, score
FROM students
WHERE score >= 60;

SELECT * FROM students
ORDER BY score DESC;

SELECT COUNT(student_id), AVG(score)
FROM students;
