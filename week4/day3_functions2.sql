USE school;

DROP TABLE IF EXISTS class_students;
DROP TABLE IF EXISTS daily_sales;

CREATE TABLE class_students (
    name VARCHAR(50),
    class_name VARCHAR(50),
    score INT
);

INSERT INTO class_students VALUES
('Puja', 'A', 80),
('Ravi', 'A', 45),
('Meena', 'B', 90),
('Anil', 'B', 70);

CREATE TABLE daily_sales (
    day_number INT,
    day_name VARCHAR(50),
    amount INT
);

INSERT INTO daily_sales VALUES
(1, 'Monday', 100),
(2, 'Tuesday', 50),
(3, 'Wednesday', 200),
(4, 'Thursday', 50);

select name,class_name,score ,row_number() over(partition by class_name order by score asc) as row_num \
from class_students 
order by class_name,row_num;

select day_name, amount,sum(amount) over(order by day_number) as running_total 
from daily_sales 
order by day_number;

select day_name, amount, lag(amount) over(order by day_number) as previous_amount 
from daily_sales
order by day_number;

select day_name,amount , lead(amount) over(order by day_number) as next_amount 
from daily_sales
order by day_number;