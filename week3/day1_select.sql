CREATE DATABASE IF NOT EXISTS school;
USE school;
DROP TABLE IF EXISTS students;
CREATE TABLE students (name VARCHAR(50), score INT);
INSERT INTO students VALUES ('Puja', 80), ('Ravi', 45), ('Meena', 90);

SELECT name FROM students;
SELECT name, score FROM students WHERE score >= 60;
SELECT name, score FROM students ORDER BY score DESC LIMIT 2;