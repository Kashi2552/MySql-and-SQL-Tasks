create database shopping_db;
use shopping_db;

create table Product(
		product_id int auto_increment primary key,
        product_name varchar(100) not null,
        category varchar(50) not null,
        price decimal(10,2) not null,
        stock int default 0,
        rating decimal(2,1) check (rating between 1 and 5));
        
describe Product;

show tables;

insert into Product (product_name,category,price,stock,rating)
values
('Samsung Galaxy S24','Electronics',74999,15,4.8),
('HP Laptop','Electronics',55999,10,4.5),
('Nike Shoes','Clothing',4999,30,4.3),
('Rice Bag 10kg','Grocery',950,50,4.2),
('Bluetooth Speaker','Electronics',2999,25,4.4),
('T-Shirt','Clothing',799,40,4.1),
('Cooking Oil 1L','Grocery',220,60,4.6),
('Smart Watch','Electronics',6999,18,4.7);

select * from Product;

select product_name,price from Product;

select category,stock from Product;

select * from product where price > 5000;

select * from Product where price < 1000;

select * from Product where price between 1000 and 5000;

select * from Product where stock > 20;

select * from Product where rating > 4;

select * from Product where category = "Electronics" and rating > 4;

select * from Product where category = "Grocery" or category = "Clothing";

select product_name,rating from Product where stock < 15;

update Product set price = 76999 where product_id = 1;

update Product set stock = 20 where product_id = 2;

update Product set category = "Accesssories" where product_id = 8;

alter table Product add Brand varchar(50);

alter table Product rename column product_name to Item_name;

alter table Product modify brand varchar(100);

alter table Product rename to Product_Details;

delete from Product_details where product_id = 6;

select * from Product_Details;

alter table Product_Details drop column Brand;

drop table Product_Details;

drop database shoppimg_db;
