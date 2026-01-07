use college;

create table student(
rollno	INT PRIMARY KEY,
name varchar(30),
marks INT NOT null,
grade VARCHAR(1),
city VARCHAR(20)
);

INSERT INTO student (rollno, name, marks, grade, city)
 VALUES
 (101,"Aman", 78,"C","Pune"),
 (102,"Chethan", 65,"D","Mumbai"),
 (103,"Bhumi", 98,"A","Mumbai"),
 (104,"Druv", 12,"F","Banglore"),
 (105,"Enamuel", 82,"B","Banglore"),
 (106,"Farhan", 93,"A","Banglore");
 
select * from student;

-- Q.1 Get names of all students who scored more than class average.
select name, marks from student
where marks > (select AVG(marks) from student);

-- Q.2 Find the names of all students with even roll numbers.
select  rollno, name from student 
where rollno IN (select rollno from student where rollno % 2 = 0); 

-- Q.3 Find the max marks from the students of Banglore
select MAX(marks) from student 
where marks IN (select marks from student where city = "Banglore");

-- or

-- sub-query written inside FROM clause 
select MAX(marks)
from (select * from student where city = "Banglore") as temp;

-- sub-query written with SELECT clause
select (select max(marks) from student), name from student;


