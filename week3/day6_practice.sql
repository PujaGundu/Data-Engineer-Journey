USE school;

SELECT name, score FROM students WHERE score >= 60 ORDER BY score DESC;

SELECT (score >= 60) AS passed, COUNT(*) AS total, AVG(score) AS avg_score
FROM students
GROUP BY passed;

SELECT students.name, students.score, subjects.subject
FROM students
LEFT JOIN subjects ON students.name = subjects.name
WHERE subjects.subject IS NULL;

SELECT name, score,
       CASE WHEN score >= 90 THEN 'A'
            WHEN score >= 60 THEN 'B'
            ELSE 'C'
       END AS grade
FROM students;

SELECT subjects.subject, COUNT(*) AS total
FROM students
INNER JOIN subjects ON students.name = subjects.name
GROUP BY subjects.subject;