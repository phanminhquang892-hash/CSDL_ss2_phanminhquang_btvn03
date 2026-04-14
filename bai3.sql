/*
| Cột         | Kiểu dữ liệu    | Ràng buộc                   
| ----------- | --------------- | --------------------------- 
| OrderID     | int             | primary key				  
| OrderDate   | date / datetime | default current_date		          
| TotalAmount | decimal(10,2)   | not nul, check >= 0        
| CustomerID  | int             | not null      

*/

create database bai3;
use bai3 ;

create table CUSTOMERS(
 CustomerId int not null primary key,
 FullName varchar(100) not null
 
);

create table ORDERS(
	OrderId int primary key not null,
    OrderDate date ,
    TotalAmount decimal(10,2) not null check (TotalAmount >= 0),
    CustomerId int not null,
    foreign key (CustomerId) references CUSTOMERS(CustomerId)
    
);

drop database bai3;
