create database employee;
use employee;
create table departments(department_id int primary key,department_name varchar(100));
create table location(location_id int primary key,location varchar(30));
create table employee(employee_id int primary key,
employee_name varchar(50),
gender enum('M','F'),
age int,hire_date date,
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2),
foreign key(department_id)references departments(department_id),
foreign key(location_id)references location(location_id));
alter table employee add email varchar(100);
alter table employee modify designation varchar(255);
alter table employee drop column age;
alter table employee change hire_date date_of_joining date;
desc employee;
rename table employee to employees;
desc location;
desc departments;
rename table departments to Departments_Inf;
rename table location to Locations;
truncate table employees;
drop table employees;
drop database employee;
drop database if exists employee;
create database employee;
use employee;
create table departments(department_id int primary key,department_name varchar(30) unique not null);
create table location(location_id int primary key auto_increment,location varchar(50) unique not null);
create table employees(employee_id int primary key,employee_name varchar(50) not null,gender char(1) check(gender in ('M' 'F')),age int check(age>=18),hire_date date default(current_date),department_id int,location_id int,foreign key(department_id)references departments(deparment_id),foreign key (location_id) references location(location_id));
desc employees;
