-- Week 5 Day 2: Keys and relationships
-- Primary key: unique ID for one exact row
-- Foreign key: connects to primary key of another table
-- One-to-one, one-to-many, many-to-many relationships

DROP TABLE IF EXISTS enrollments;

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    subject TEXT
);

INSERT INTO enrollments (enrollment_id, student_id, subject) VALUES
(1, 1, 'SQL'),
(2, 3, 'SQL'),
(3, 1, 'Python');

SELECT students.name, enrollments.subject
FROM students
LEFT JOIN enrollments
ON students.student_id = enrollments.student_id;

-- Foreign key test: student 99 does not exist, so this fails
-- INSERT INTO enrollments (enrollment_id, student_id, subject)
-- VALUES (4, 99, 'SQL');

-- Week 5 Day 3: Normalization
-- 1NF: one cell, one value only
-- 2NF: every column depends on full primary key, not part of it
-- 3NF: column depends directly on primary key, not through another column