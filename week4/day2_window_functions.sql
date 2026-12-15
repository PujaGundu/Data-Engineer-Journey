USE school;

DROP TABLE IF EXISTS window_students;

CREATE TABLE window_students (
    name VARCHAR(50),
    score INT
);

INSERT INTO window_students VALUES
('Puja', 80),
('Ravi', 45),
('Meena', 90),
('Anil', 80);


select name ,score , row_number() over(order by score asc) as position_number 
from window_students 
order by score asc;

select name, score , rank() over(order by score asc ) as rank_number 
from window_students 
order by score asc;

select name, score, dense_rank() over(order by score asc) as dense_rank_number 
from window_students 
order by score asc ;