create database shopManager;
use shopManager;

create table customers (
	customerId int primary key,
    customerName varchar(50) not null,
    customerEmail varchar(150) unique not null
);

select * from customers;

create table orders (
	ordersId int primary key,
    ordersDate datetime default (current_timestamp()),
    price decimal(10,2) check (price >= 0)  not null,
    customerId int not null,
    foreign key(customerId) references customers (customerId)
)
