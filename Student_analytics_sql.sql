create database student_analytics;
use student_analytics;

create table students(
       Student_ID int primary key,
       Gender varchar(10),
       Age int,
       Department varchar(50),
       Semester int,
       City varchar(50),
       Study_Hours decimal(4,1),
       Sleep_Hours decimal(4,1),
       Attendance decimal(5,1),
       Previous_Grade decimal(5,1),
       Internet_Hours decimal(4,1),
       Screen_Time decimal(4,1),
       Exam_Preparation varchar(10),
       Extracurricular varchar(10),
       Familly_Income varchar(20),
       Part_Time_Job varchar(10),
       Scholarship varchar(10),
       Stress_Level varchar(20),
       Final_Score decimal(5,1),
       Performance_Level varchar(20),
       Attendance_Status varchar(20),
       Study_Level varchar(20),
       Sleep_Category varchar(30),
       Internet_Usage varchar(20)
);
select * from students limit 10;
select count(*) from students;
select count(*) from students where Sleep_Hours is null;
select count(*) from students where Attendance is null;
select round(avg(Final_Score),2) as Average_Score from students;
select max(Final_Score) from students;
select min(Final_Score) from students;
select round(avg(Study_Hours),2)  from students;
select round(avg(Attendance),2)  from students;

select Department,round(avg(Final_Score),2) as Average_Score from students group by Department order by Average_Score DESC;-- which department perform best --
select City,round(avg(Final_Score),2) as Average_Score from students group by City order by Average_Score DESC;
select Gender,round(avg(Final_Score),2) as Average_Score from students group by Gender;
select Scholarship,round(avg(Final_Score),2) as Average_Score from students group by Scholarship ;
select Stress_Level,round(avg(Final_Score),2) as Average_Score from students group by Stress_Level ;
select Exam_Preparation,round(avg(Final_Score),2) as Average_Score from students group by Exam_Preparation ;
select Family_Income,round(avg(Final_Score),2) as Average_Score from students group by Family_Income ;
select Semester,round(avg(Final_Score),2) as Average_Score from students group by Semester order by Semester ;
-- top performer --
select Student_ID,Department,Final_Score from students order by Final_Score desc limit 20;
select Student_ID,Department,Final_Score from students order by Final_Score asc limit 20;

-- filter --
select * from students where Study_Hours>7;
select * from students where Attendance>90;
select * from students where Scholarship='Yes';

-- group by --
select Department,Gender,round(avg(Final_Score),2) from students group by Department,Gender;

-- case statement --
select Student_ID,Final_Score,
case
    when Final_Score>=90 then "Excellent"
    when Final_Score>=75 then "Good"
    when Final_Score>=60 then "Average"
    else "Poor"
end as Grade_Category from students;

-- view --
create view high_performers as select * from students where Final_Score>=90;
select * from high_performers;

-- window function --
select Student_ID,Department,Final_Score,Rank() over (order by Final_Score desc) as Student_Rank from students;









