-- =====================================
-- EXAMPLE 1
-- Student–Teacher (M-M) Relationship
-- =====================================

-- Table creation
create table stud01
(s_no int primary key,
s_name varchar(100),
s_class varchar(100),
s_addr varchar(100)
);

-- Table creation
create table Teacher
(t_no int primary key,
t_name varchar(100),
qualification varchar(100),
exp varchar(1000)
);

-- Table creation
create table S_T01
(s_no int,foreign key(s_no) references stud01(s_no) on update cascade on delete cascade,
t_no int,foreign key(t_no) references Teacher(t_no) on update cascade on delete cascade,
subject varchar(100)
);

insert into stud01 values(01,'deepa','fybsc','nibm');
insert into stud01 values(02,'rohini','fybsc','camp');
insert into stud01 values(03,'gupta','fybsc','kondhwa');
insert into stud01 values(04,'sanskruti','fybsc','bibiwadi');

insert into Teacher values(901,'Mr.rajesh','MCA','9years');
insert into Teacher values(902,'Miss.Aliya','MCA','2years');
insert into Teacher values(903,'Miss.saniya','MPhil','8years');
insert into Teacher values(904,'Miss.sana','B.Ed','5years');     

insert into S_T01 values(01,901,'c-program');
insert into S_T01 values(01,903,'DBMS');
insert into S_T01 values(02,901,'c-program');
insert into S_T01 values(02,902,'CF');
insert into S_T01 values(02,903,'DBMS');
insert into S_T01 values(03,901,'c-program');
insert into S_T01 values(03,902,'CF');
insert into S_T01 values(03,904,'H&N');
insert into S_T01 values(04,901,'c-program');
insert into S_T01 values(04,903,'DBMS');

-- Sample Queries

--a) List the teacher details whose qualification is 'MPhil'
select * from Teacher where qualification='MPhil'; 

--b)List subject wise total number of students.
select count(distinct s_no), subject from S_T01 group by subject; 

--c)Alter table student to add attribute 'Contact No'.
alter table stud01 add column contact_no int;

--d)List total number of subjects taught by each teacher.
select count(subject) from S_T01 group by t_no ; 

--e) Update Teacher qualification to 'Ph.D' of 'Mr.rajesh'.
update Teacher set qualification='Ph.D' where t_name ='Mr.rajesh'; 

-- =====================================
-- EXAMPLE 2
-- Owner-Property (1-M) Relationship
-- =====================================

-- Table creation
drop table if exists property cascade;
create table property
(p_no int primary key,
description varchar(100),
area varchar(100)
);

-- Table creation
drop table if exists owner cascade;
create table owner
(o_name varchar(100),
o_addr varchar(100),
phone int,
p_no int,foreign key(p_no) references property(p_no) on update cascade on delete cascade 
);

insert into property values(001,'2bkh','loni');
insert into property values(002,'3bkh','khurd');
insert into property values(003,'1bkh','camp');
insert into property values(004,'2bkh','camp');
insert into property values(005,'1bkh','nibm');
insert into property values(006,'2bkh','nibm');
insert into property values(007,'2bkh','chinchwad');
insert into property values(008,'4bkh','chinchwad');
insert into property values(009,'1bkh','kondhwa');
insert into property values(010,'2bkh','kondhwa');

insert into owner values('Mr.suhail','pune',123456789,001);
insert into owner values('Mr.suhail','pune',123456789,004);
insert into owner values('Mr.patil','panvel',987654321,002);
insert into owner values('Miss.namra','kondhwa',98782735,005);
insert into owner values('Miss.namra','kondhwa',98782735,008);
insert into owner values('miss.naaz','nibm',987865656,006);
insert into owner values('Miss.naaz','nibm',987867465,003);
insert into owner values('Miss.jaya','mumbai',98782735,007);
insert into owner values('Miss.jaya','mumbai',98782735,009);
insert into owner values('Mr.ziya','camp',98782735,010);

-- Sample Queries

--a)List details of property whose owner name is 'Mr.Suhail'.
select * from property,owner where property.p_no=owner.p_no and o_name='Mr.suhail';

--b)Find area wise total number of owner.
select count(distinct o_name) from property,owner where property.p_no=owner.p_no group by area ;

--c)Delete the owner who lives in 'Pune'.
delete from owner where o_addr='pune';

--d)Update owner 'Mr. Patil' property description to 3BHK'.
update property set description ='3bhk' where property.p_no=owner.p_no and o_name='Mr.patil';

--e) List properties details with owner name in 'Chinchwad' area.
select * from property,owner where property.p_no=owner.p_no and area='chinchwad';


-- =====================================
-- EXAMPLE 3
-- Department-Employee (1-M) Relationship
-- =====================================

-- Table creation
drop table if exists department ;
create table department 
(d_no int primary key,
d_name varchar(100),
d_loc varchar(100)
);

-- Table creation
drop table if exists employee  cascade;
create table employee 
(e_no int primary key,
e_name varchar(100),
designation varchar(100),
salary int,
d_no int,foreign key(d_no) references department (d_no) on update cascade on delete cascade
);

insert into department  values(01,'computer science','camp');
insert into department  values(02,'mathematices','kothrud');
insert into department  values(03,'electronics','vidyapeth');
insert into department  values(04,'physics','hadapsar');
insert into department  values(05,'biology','wakad');

insert into employee  values(101,'asad','professor',80000,01);
insert into employee  values(102,'rohit','assistant prof',60000,01);
insert into employee  values(103,'neha','lecturer',50000,02);
insert into employee  values(104,'rohan','professor',85000,03);
insert into employee  values(105,'smita','clerk',30000,02);
insert into employee  values(106,'karan','lab assistant',35000,03);
insert into employee  values(107,'nikhil','professor',90000,04);
insert into employee  values(108,'anuj','researcher',55000,05);
insert into employee  values(109,'nicheket','lab technician',10000,05);
insert into employee  values(110,'sunita','assistant prof',60000,04);

-- Sample Queries

--a)Find the employee details whose name starts with R.
select * from employee  where e_name like 'r%';

--b)Find sum of salary of employees department wise.
select sum(salary) from employee  group by d_no;

--c)Delete employee details who are working as designation 'clerk'.
delete from employee  where designation='clerk';

--d)List employees with department details whose salary is in between 20000 to 30000.
select e_name,department .d_name from employee ,department  where department .d_no=employee .d_no and salary between 20000 and 30000;

--e) List department wise total number of employees.
select department .d_name ,count(employee .e_no) from department  ,employee  where employee .d_no=department .d_no group by d_name;
 
