use school;
select student.name,student.class_name, student.score 
from class_students as student
where student.score <(select avg(classmate.score) 
from class_students as classmate 
where classmate.class_name = student.class_name);

select student.name,classmate.name,student.class_name 
from class_students as student 
join class_students as classmate on student.class_name = classmate.class_name 
where student.name <> classmate.name;