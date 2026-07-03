--CREATE DATABASE MiniEcommerceDB;
--GO
--USE MiniEcommerceDB;
--GO
--CREATE TABLE Users (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    FullName NVARCHAR(50) NOT NULL,
--    Email NVARCHAR(100) NOT NULL UNIQUE,
--    Password NVARCHAR(100) NOT NULL
--);
--CREATE TABLE Products (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100) NOT NULL,
--    Price DECIMAL(10,2) NOT NULL,
--    Image NVARCHAR(200) NOT NULL
--);

--INSERT INTO Products (Name, Price, Image) VALUES

--('Monster Laptop', 44999.99, 'Monster Laptop.jpg'),
--('Monster Mouse', 499.50, 'Monster Mouse.jpg'),
--('JBL kulaklýk', 1500.00, 'JBL kulaklýk.jpg'),
--('Xiaomi Note 13 Pro', 14999.99, 'Xiaomi Note 13 Pro.jpg'),
--('airpods pro 2', 13000, 'airpods pro 2.jpg'),
--('Sony Playstation 5 slim digital', 29499.00, 'Sony Playstation 5 slim digital.jpg'),
--('GoPro Hero 13', 26000, 'GoPro Hero 13.jpg'),
--('Led Klavye', 750, 'Led Klavye.jpg'),
--('Xiaomi Redmi Watch 5 Active', 14000, 'Xiaomi Redmi Watch 5 Active.jpg');


--delete from products where Id=47;

select*from products;