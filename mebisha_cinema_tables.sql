USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_bookingcombo;
DROP TABLE IF EXISTS mebisha_bookingseat;
DROP TABLE IF EXISTS mebisha_combo;
DROP TABLE IF EXISTS mebisha_payment;
DROP TABLE IF EXISTS mebisha_offer;
DROP TABLE IF EXISTS mebisha_customer;
DROP TABLE IF EXISTS mebisha_booking;
DROP TABLE IF EXISTS mebisha_seat;
DROP TABLE IF EXISTS mebisha_movie;
DROP TABLE IF EXISTS mebisha_show;
DROP TABLE IF EXISTS mebisha_screen;
DROP TABLE IF EXISTS mebisha_theatre;
GO

CREATE TABLE mebisha_theatre (
    TheatreID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50),
    Phone VARCHAR(20)
);

CREATE TABLE mebisha_screen (
    ScreenID INT PRIMARY KEY,
    ScreenNo INT,
    Capacity INT,
    TheatreID INT
);

CREATE TABLE mebisha_show (
    ShowID INT PRIMARY KEY,
    ShowDate DATE,
    ShowTime TIME,
    TicketPrice DECIMAL(10,2),
    ScreenID INT,
    MovieID INT
);

CREATE TABLE mebisha_movie (
    MovieID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(30),
    MovieLanguage VARCHAR(30),
    Duration INT,
    CastMembers VARCHAR(200)
);

CREATE TABLE mebisha_seat (
    SeatID INT PRIMARY KEY,
    SeatNo VARCHAR(10),
    SeatType VARCHAR(20),
    ScreenID INT
);

CREATE TABLE mebisha_booking (
    BookingID INT PRIMARY KEY,
    BookingDate DATE,
    TotalAmount DECIMAL(10,2),
    ShowID INT,
    CustomerID INT,
    OfferID INT
);

CREATE TABLE mebisha_customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE mebisha_offer (
    OfferID INT PRIMARY KEY,
    OfferName VARCHAR(50),
    DiscountPercent INT
);

CREATE TABLE mebisha_payment (
    PaymentID INT PRIMARY KEY,
    Amount DECIMAL(10,2),
    PayMode VARCHAR(20),
    PaymentDate DATE,
    BookingID INT
);

CREATE TABLE mebisha_combo (
    ComboID INT PRIMARY KEY,
    ComboName VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE mebisha_bookingseat (
    BookingID INT,
    SeatID INT,
    PRIMARY KEY (BookingID, SeatID)
);

CREATE TABLE mebisha_bookingcombo (
    BookingID INT,
    ComboID INT,
    PRIMARY KEY (BookingID, ComboID)
);

GO
