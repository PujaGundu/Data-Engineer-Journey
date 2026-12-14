use school
with high_scores as (select name,score from students where score >= 80 )
select * from high_scores;

with high_scores as (select name, score from students where score >= 80)
select count(*) from high_scores;

with high_scores as (select name, score from students where score >= 80)
select * from high_scores order by score asc;

with passing_students as (select name,score from students where score >= 60 ), 
 below_90 as (select name,score from passing_students where score < 90 ) 
 select * from below_90;