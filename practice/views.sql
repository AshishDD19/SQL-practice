CREATE VIEW view1 as 
SELECT rollno, name, grade FROM student;

select * from view1;

select * from view1
where grade = "A";

DROP VIEW view1;