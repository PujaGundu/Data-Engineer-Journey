USE school;

SELECT students.name, students.score, subjects.subject
FROM students
INNER JOIN subjects ON students.name = subjects.name
WHERE students.score >= 60
ORDER BY students.score DESC;

SELECT students.name, students.score, subjects.subject
FROM students
LEFT JOIN subjects ON students.name = subjects.name
WHERE subjects.subject IS NULL;

SELECT subjects.subject, COUNT(*) AS total
FROM students
INNER JOIN subjects ON students.name = subjects.name
GROUP BY subjects.subject;