use college;

-- use of Foreign key
create table department(
id int primary key,
name varchar(30)
);

insert into department
values (1,"Maths"),
	   (2,"Phyiscs"),
       (3,"Chemistry");
       
update department
set id = 4
where id = 1;

select * from department;

create table teacher(
id int primary key,
name varchar(30),
dept_id int,
foreign key (dept_id) references department(id)
on update cascade
on delete cascade
);

insert into teacher
values (101,"Adam",2),
	   (102,"Eve",1),
	   (103,"Donald",1),
	   (104,"Mandy",3);

select * from teacher;

-- ALERT clause
select * from student;

-- rename in the table.
alter table student
rename to stu;

-- add new column
alter table student
add column age int  not null default 23;

-- modify columns datatype and constrain
alter table student
modify age varchar(2) ;

insert into student (rollno,name,marks,age)
values (107,"Gina",67,24);

-- change column name
alter table student
change age stu_age int not null;

-- delete the column
alter table student
drop column stu_age;

-- TRUNCATE clause
truncate table teacher;
select * from teacher;

-- Q2. In the student table :
-- a. Change the name of columrö to "full-name".
alter table student
change column name full_name varchar(30);

-- b. Delete all the students who scored marks less than 80.
delete from student
where marks < 80;

-- c. Delete the column for grades.
alter table student
drop column grade;

select * from student;

