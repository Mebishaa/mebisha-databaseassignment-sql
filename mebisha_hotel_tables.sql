USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_guestservice;
DROP TABLE IF EXISTS mebisha_reservationroom;
DROP TABLE IF EXISTS mebisha_payment;
DROP TABLE IF EXISTS mebisha_invoice;
DROP TABLE IF EXISTS mebisha_service;
DROP TABLE IF EXISTS mebisha_guest;
DROP TABLE IF EXISTS mebisha_reservation;
DROP TABLE IF EXISTS mebisha_employee;
DROP TABLE IF EXISTS mebisha_branch;
DROP TABLE IF EXISTS mebisha_room;
DROP TABLE IF EXISTS mebisha_roomtype;
GO

CREATE TABLE mebisha_roomtype (
    RoomTypeID INT PRIMARY KEY,
    TypeName VARCHAR(50),
    Price DECIMAL(10,2),
    Capacity INT
);

CREATE TABLE mebisha_room (
    RoomID INT PRIMARY KEY,
    RoomNo VARCHAR(10),
    Status VARCHAR(20),
    RoomTypeID INT,
    BranchID INT
);

CREATE TABLE mebisha_branch (
    BranchID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50),
    Phone VARCHAR(20)
);

CREATE TABLE mebisha_employee (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100),
    Role VARCHAR(50),
    Phone VARCHAR(20),
    BranchID INT
);

CREATE TABLE mebisha_reservation (
    ReservationID INT PRIMARY KEY,
    CheckIn DATE,
    CheckOut DATE,
    GuestID INT
);

CREATE TABLE mebisha_guest (
    GuestID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE mebisha_service (
    ServiceID INT PRIMARY KEY,
    ServiceName VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE mebisha_invoice (
    InvoiceID INT PRIMARY KEY,
    InvoiceDate DATE,
    TotalAmount DECIMAL(10,2),
    ReservationID INT
);

CREATE TABLE mebisha_payment (
    PaymentID INT PRIMARY KEY,
    Amount DECIMAL(10,2),
    Method VARCHAR(30),
    PaymentDate DATE,
    InvoiceID INT
);

CREATE TABLE mebisha_reservationroom (
    ReservationID INT,
    RoomID INT,
    PRIMARY KEY (ReservationID, RoomID)
);

CREATE TABLE mebisha_guestservice (
    GuestID INT,
    ServiceID INT,
    PRIMARY KEY (GuestID, ServiceID)
);

GO
