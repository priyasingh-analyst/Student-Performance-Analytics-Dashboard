use priya;
select * from exams;
select * from exams where `math score` IS NULL or `reading score` IS NULL or `writing score` IS NULL;
create view student_analysis as
select * ,(
`math score`+`reading score`+`writing score`) as total_avg,
(`math score`+`reading score`+`writing score`)/3 as avg_score,
case 
when (`math score`+`reading score`+`writing score`)/3 >= 80 THEN 'EXCELLENT'
WHEN (`math score`+`reading score`+`writing score`)/3 >=60 THEN 'AVERAGE'
ELSE 'POOR'
END AS PERFORMNACE_CATEGORY,
CASE
WHEN(`math score`+`reading score`+`writing score`)/3 < 50 THEN 'AT RISK'
ELSE 'SAFE'
END AS RISK_FLAG FROM EXAMS;
select * from student_analysis where risk_flag = 'at risk';
select gender,avg(avg_score) as avg_score from student_analysis group by gender; 