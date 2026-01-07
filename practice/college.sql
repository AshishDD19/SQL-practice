create database college;
use college;

create table student (
rollno	INT PRIMARY KEY,
name varchar(30),
marks INT NOT null,
grade VARCHAR(1),
city VARCHAR(20)
);
drop table student;
INSERT INTO student (rollno, name, marks, grade, city)
 VALUES
 (101,"Aman", 78,"C","Pune"),
 (102,"Chethan", 65,"D","Mumbai"),
 (103,"Bhumi", 98,"A","Mumbai"),
 (104,"Druv", 12,"F","Banglore"),
 (105,"Enamuel", 82,"B","Banglore"),
 (106,"Farhan", 93,"A","Banglore");
 
select distinct city from student;

select * from student where marks >80;
select * from student where marks > 80 and city = "Banglore";
select * from student where marks > 80 or city = "Banglore";
select * from student where marks between 70 and 100;
select * from student where city in ("Pune" , "Mumbai");
select * from student where city not in ("Pune" , "Mumbai");

select * from student limit 3;
select * from student where marks > 70 limit 3;

-- order by clause
select * from student order by marks desc limit 3;
select * from student order by grade asc;

-- aggreate functions
select max(marks) from student;
select avg(marks) from student;
select  count(distinct city) from student;

-- group by clause
-- count no. of students in each city 
select city, count(name) from student group by city;

-- Q1. Write the Query to find avg marks in each city in ascending order. 
select city, avg(marks) from student group by city order by avg(marks) asc;

-- having clause
-- count no. of students in each city where max marks cross 90
SELECT city, count(rollno)
FROM student
GROUP BY city
HAVING MAX(marks) > 90;

select city
from student 
where grade = "A"
group by city
having max(marks) > 90
order by city;

-- Update 
UPDATE student
SET grade = "O"
WHERE grade = "A";

update student
set marks = 55
where name = "Chethan";

update student 
set grade = "E"
where marks between 50 and 60;

-- increase all marks by 1
update student
set marks = marks + 1;

select * from student;


-- Delete
DELETE FROM student
WHERE marks < 35;
select * from student;