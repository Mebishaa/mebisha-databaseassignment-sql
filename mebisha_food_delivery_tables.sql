USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_rating;
DROP TABLE IF EXISTS mebisha_payment;
DROP TABLE IF EXISTS mebisha_coupon;
DROP TABLE IF EXISTS mebisha_orderitem;
DROP TABLE IF EXISTS mebisha_order;
DROP TABLE IF EXISTS mebisha_rider;
DROP TABLE IF EXISTS mebisha_menuitem;
DROP TABLE IF EXISTS mebisha_restaurant;
DROP TABLE IF EXISTS mebisha_customer;
DROP TABLE IF EXISTS mebisha_address;
GO

CREATE TABLE mebisha_address (
    AddressID INT PRIMARY KEY,
    Street VARCHAR(100),
    City VARCHAR(50),
    CustomerID INT
);

CREATE TABLE mebisha_customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE mebisha_restaurant (
    RestaurantID INT PRIMARY KEY,
    Name VARCHAR(100),
    Address VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE mebisha_menuitem (
    ItemID INT PRIMARY KEY,
    ItemName VARCHAR(100),
    Price DECIMAL(10,2),
    RestaurantID INT
);

CREATE TABLE mebisha_rider (
    RiderID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Vehicle VARCHAR(30)
);

CREATE TABLE mebisha_order (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20),
    CustomerID INT,
    RestaurantID INT,
    RiderID INT,
    CouponID INT
);

CREATE TABLE mebisha_orderitem (
    OrderItemID INT PRIMARY KEY,
    Quantity INT,
    OrderID INT,
    ItemID INT
);

CREATE TABLE mebisha_coupon (
    CouponID INT PRIMARY KEY,
    Code VARCHAR(20),
    DiscountPercent INT
);

CREATE TABLE mebisha_payment (
    PaymentID INT PRIMARY KEY,
    Amount DECIMAL(10,2),
    Method VARCHAR(30),
    OrderID INT
);

CREATE TABLE mebisha_rating (
    RatingID INT PRIMARY KEY,
    Score INT,
    Comment VARCHAR(200),
    OrderID INT
);

GO
