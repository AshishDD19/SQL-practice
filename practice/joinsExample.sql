use college;
create table student(
id int primary key,
name varchar(30));

insert into student (id,name)
values (101, "adam"),
	   (102, "bob"),
       (103, "cacey");
select * from student;

create table course(
id int primary key,
name varchar(30));

insert into course (id,name)
values (102, "english"),
	   (105, "maths"),
       (103, "science"),
       (107, "CS");
select * from course;      

-- INNER JOIN
select * from 
student as s
INNER JOIN 
course as c
ON s.id = c.id; 

-- OUTER JOIN
-- LEFT JOIN
select * from 
student as s
LEFT JOIN 
course as c
ON s.id = c.id; 

-- RIGHT JOIN
select * from 
student as s
RIGHT JOIN 
course as c
ON s.id = c.id;


-- FULL JOIN
select * from 
student as s
LEFT JOIN 
course as c
ON s.id = c.id
UNION
select * from
student as s
RIGHT JOIN
course as c
on s.id = c.id;

-- LEFT EXCLUSIVE JOIN
select * from
student as s
LEFT JOIN course as c
on s.id = c.id
where c.id IS NULL; 

-- RIGHT EXCLUSIVE JOIN
select * from
student as s
RIGHT JOIN course as c
on s.id = c.id
where s.id IS NULL;

-- FULL EXCLUSIVE JOIN
select * from 
student as s
LEFT JOIN 
course as c
ON s.id = c.id
where c.id is NULL
UNION
select * from
student as s
RIGHT JOIN
course as c
on s.id = c.id
where s.id IS NULL;

-- SELF JOIN
CREATE TABLE employee(
id INT PRIMARY KEY,
name VARCHAR(50),
manager_id INT);

INSERT INTO employee (id, name , manager_id) values
(101,"adam",103),
(102,"bob", 104),
(103,"casey", NULL),
(104,"donald",103);

select * from employee ;

select a.name as manager_name , b.name
from employee as a
JOIN employee as b
where a.id = b.manager_id;
 
 
 -- UNION
 select name from employee
 UNION 
 select name from employee;
 
 -- UNION ALL
 select name from employee
 UNION ALL 
 select name from employee;