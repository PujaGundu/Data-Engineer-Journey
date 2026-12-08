USE school;

SELECT name, score,
       CASE WHEN score >= 90 THEN 'A'
            WHEN score >= 60 THEN 'B'
            ELSE 'C'
       END AS grade
FROM students;

SELECT name, UPPER(name) AS upper_name, LENGTH(name) AS name_length
FROM students;

SELECT CURDATE() AS today, YEAR(CURDATE()) AS year, MONTH(CURDATE()) AS month;

SELECT students.name, COALESCE(subjects.subject, 'No subject') AS subject
FROM students
LEFT JOIN subjects ON students.name = subjects.name;