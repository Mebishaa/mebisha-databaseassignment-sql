USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_category;
DROP TABLE IF EXISTS mebisha_product;
DROP TABLE IF EXISTS mebisha_orderitem;
DROP TABLE IF EXISTS mebisha_order;
DROP TABLE IF EXISTS mebisha_payment;
DROP TABLE IF EXISTS mebisha_seller;
DROP TABLE IF EXISTS mebisha_review;
DROP TABLE IF EXISTS mebisha_customer;
DROP TABLE IF EXISTS mebisha_address;
GO

CREATE TABLE mebisha_address (
    AddressID INT PRIMARY KEY,
    Street VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    CustomerID INT
);

CREATE TABLE mebisha_customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE mebisha_review (
    ReviewID INT PRIMARY KEY,
    Rating INT,
    Comment VARCHAR(200),
    ReviewDate DATE,
    CustomerID INT,
    ProductID INT
);

CREATE TABLE mebisha_seller (
    SellerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE mebisha_payment (
    PaymentID INT PRIMARY KEY,
    Amount DECIMAL(10,2),
    Method VARCHAR(30),
    PaymentDate DATE,
    OrderID INT
);

CREATE TABLE mebisha_order (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20),
    CustomerID INT,
    AddressID INT
);

CREATE TABLE mebisha_orderitem (
    OrderItemID INT PRIMARY KEY,
    Quantity INT,
    OrderID INT,
    ProductID INT
);

CREATE TABLE mebisha_product (
    ProductID INT PRIMARY KEY,
    Name VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT,
    CategoryID INT,
    SellerID INT
);

CREATE TABLE mebisha_category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);

GO
