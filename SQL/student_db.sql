create database student_db;
use student_db;
create table student_details(id int auto_increment primary key,
							f_name varchar(30) not null,
                            l_name varchar(30),
                            age int check(age >= 18),
                            gender enum("male","female","others"),
                            course enum ("Data Science","Data Analytics","Mern Stack"),
                            city varchar(30) not null,
                            email varchar(50) unique,
                            phone_no int,
                            admission_date date,
                            status enum ("active","inactive") default "active");
select * from student_details;                    
insert into student_details(f_name,l_name,age,gender,course,city,email,phone_no,admission_date)values("Rahul","Krishna",22,"male","Data Science","Kochi", "rahul.krishna@gmail.com",987654321,"2026-06-15"),
																									 ("Anjali","Menon",21,"female","Data Analytics","Thrissur","anjali.menon@gmail.com",987654322,"2026-06-18"),
																									 ("Arun","Nair",24,"male","Mern Stack","Kozhikode","arun.nair@gmail.com",987654323,"2026-06-20"),
																									 ("Meera","Joseph",23,"female","Data Science","Alappuzha","meera.joseph@gmail.com",987654324,"2026-06-22"),
																									 ("Leo","Das",20,"male","Data Analytics","Kottayam","Leo.das@gmail.com",987654325,"2026-06-25"),
																									 ("Sneha","Varghese",25,"female","Mern Stack","Kannur","sneha.varghese@gmail.com",987654326,"2026-06-28");
select f_name, course,city from student_details;		

select * from student_details where course = "Data Science";		

select * from student_details where age>20;

select * from student_details where f_name = "Leo";																			