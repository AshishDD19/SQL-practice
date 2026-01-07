mysql> use college;
Database changed
mysql> show tables;
+-------------------+
| Tables_in_college |
+-------------------+
| course            |
| department        |
| employee          |
| teacher           |
+-------------------+
4 rows in set (0.03 sec)

mysql> select * from course;
+-----+---------+
| id  | name    |
+-----+---------+
| 102 | english |
| 103 | science |
| 105 | maths   |
| 107 | CS      |
+-----+---------+
4 rows in set (0.27 sec)

mysql> create table student (
    -> rollno	INT PRIMARY KEY,
    -> name varchar(30),
    -> marks INT NOT null,
    -> grade VARCHAR(1),
    -> city VARCHAR(20)
    -> );
Query OK, 0 rows affected (0.31 sec)

mysql> INSERT INTO student (rollno, name, marks, grade, city)
    ->  VALUES
    ->  (101,"Aman", 78,"C","Pune"),
    ->  (102,"Chethan", 65,"D","Mumbai"),
    ->  (103,"Bhumi", 98,"A","Mumbai"),
    ->  (104,"Druv", 12,"F","Banglore"),
    ->  (105,"Enamuel", 82,"B","Banglore"),
    ->  (106,"Farhan", 93,"A","Banglore");
Query OK, 6 rows affected (0.15 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql>  select * from student;
+--------+---------+-------+-------+----------+
| rollno | name    | marks | grade | city     |
+--------+---------+-------+-------+----------+
|    101 | Aman    |    78 | C     | Pune     |
|    102 | Chethan |    65 | D     | Mumbai   |
|    103 | Bhumi   |    98 | A     | Mumbai   |
|    104 | Druv    |    12 | F     | Banglore |
|    105 | Enamuel |    82 | B     | Banglore |
|    106 | Farhan  |    93 | A     | Banglore |
+--------+---------+-------+-------+----------+
6 rows in set (0.00 sec)

mysql> select * from student where marks > 80 and city = "Banglore";
+--------+---------+-------+-------+----------+
| rollno | name    | marks | grade | city     |
+--------+---------+-------+-------+----------+
|    105 | Enamuel |    82 | B     | Banglore |
|    106 | Farhan  |    93 | A     | Banglore |
+--------+---------+-------+-------+----------+
2 rows in set (0.00 sec)

mysql> notee; 
