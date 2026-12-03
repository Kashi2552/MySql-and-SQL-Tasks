create database company_db;
use company_db;
create table employee(id int auto_increment primary key,
						 f_name varchar(30) not null,
                         l_name varchar(30),
                         age int check(age >= 18),
                         email varchar(50) unique,
                         gender enum("male","female","others"),
                         status enum("active","inactive") default "active");
                         
select * from employee;
describe employee;
insert into employee(f_name,l_name,age,email,gender)values("arun","s",25,"a@gmail.com","male"),
														  ("amal","r",28,"amal@gmail.com","male"),
                                                          ("rahul","ravi",29,"rahulrr@gmail.com","male");
select f_name,status,email from employee where id = 2;

alter table employee rename column f_name to first_name;
alter table employee modify email varchar(100);
alter table employee add salary decimal(10,2) default 5000;
alter table employee drop column salary;

update employee set age = 26 where id = 1;
update employee set email = "amalnath@gmail.com" where id = 2;
update employee set first_name = "vinay",l_name = "vk",age = 32,email = "vinayvk@gmail.com",gender = "male" where id = 2;
update employee set age = null where id = 2;

delete from employee where id = 3;
delete from employee;
truncate table employee;

alter table employee rename to employees;
select * from employees;


insert into employees(first_name,l_name,age,email,gender)values("anu","k",24,"anu@gmail.com","female"),
															   ("Roshan","L",25,"roshan@gmail.com","male"),
                                                               ("Shreya","S",28,"shreya@gmail.com","female");
                                                               
update employees set first_name = "vinay",l_name = "vk",age = 32,email = "vinayvk@gmail.com",gender = "male" where id = 2;
update employees set first_name = "meera",l_name = "y",age = 30,email = "meera@gmail.com",gender = "female" where id = 3;

select * from employees where age > 30;
select * FROM employees where gender = "male";
select first_name,age from employees where age < 30;
select * from employees where first_name = "arun";

alter table employees add salary decimal (10,2) default 30000;
update employees set salary = 15000 where id = 2;
update employees set salary = 18000 where id = 4;
select * from employees where salary >= 20000;

select * from employees where age != 32;
select * from employees where age > 25 and age < 32;
select * from employees where age between 25 and 32;

select * from employees where age = 30 and gender = "male";
select * from employees where age <= 30 or gender != "male";


# order by - used to sort the result set of a query in either ascending or descending order.
select * from employees order by age;
select * from employees order by age desc;     # desc - in descending order

select first_name age from employees order by first_name;
select first_name age from employees order by first_name desc;

# limit 
# SQL LIMIT clause is used to restrict the number of records returned by a query
select * from employees limit 2;

select * from employees order by age limit 2;
select * from employees order by age desc limit 2;

select first_name,email,age from employees order by age desc limit 1;