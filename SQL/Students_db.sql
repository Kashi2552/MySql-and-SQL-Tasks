create database Students_db;
use Students_db;

create table student_details(id int auto_increment primary key,
							name varchar(30) not null,
                            age int check(age >= 18),
                            place varchar(30) not null,
                            email varchar(50) unique,
                            mark int check (mark <= 100),
                            gender enum("male","female","others"));
describe student_details;

insert into student_details(name,age,place,email,mark,gender)values
			("anu",20,"Thrissur","anu12@gmail.com",75,"female"),
			("Roshan",22,"Kozhikkode","roshanmathew@gmail.com",82,"male"),
            ("Goutham",19,"Kollam","goutham32@gmail.com",90,"male"),
            ("Gopika",22,"Trivandrum","gopikavenu@gmail.com",85,"female"),
            ("Vimal",23,"Palakkad","vimalkumar@gmail.com",55,"male"),
            ("Xavier",25,"Ernakulam","xavierxavi@gmail.com",80,"male"),
            ("Nivin",21,"Idukki","nivinpaul@gmail.com",98,"male"),
            ("Aswathy",20,"Trivandrum","aswathyachu@gmail.com",85,"female");

select * from student_details;

select count(*) from student_details;
select count(*) from student_details where gender = "female";
select count(*) as female_count from student_details where gender = "female";

select sum(mark) from student_details; 
select sum(mark) as total_marks from student_details; 

select count(*) from student_details where mark > 80;

select avg(age) from student_details; 
select avg(age) as mean_age from student_details; 

select avg(mark) from student_details where gender = "male";
select avg(mark) from student_details where gender = "female";

select max(mark) from student_details;
select min(mark) from student_details;

select name,mark from student_details order by mark desc limit 1;

select name,mark from student_details where mark = (select max(mark) from student_details);
select name,mark from student_details where mark = (select min(mark) from student_details);

select name,age from student_details order by age desc limit 1;
select name,age from student_details where age = (select max(age) from student_details);

select avg(mark) from student_details;
select name,mark from student_details where mark > (select avg(mark) from student_details); 

select name from student_details where name like 'A%';
select name from student_details where name like '%N';