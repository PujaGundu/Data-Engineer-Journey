USE school;

SELECT COUNT(*) AS total_students,
       SUM(score) AS total_score,
       AVG(score) AS avg_score,
       MIN(score) AS min_score,
       MAX(score) AS max_score
FROM students;

SELECT (score >= 60) AS passed, COUNT(*) AS total, AVG(score) AS avg_score
FROM students
GROUP BY passed;

SELECT (score >= 60) AS passed, COUNT(*) AS total, AVG(score) AS avg_score
FROM students
GROUP BY passed
HAVING AVG(score) > 50;