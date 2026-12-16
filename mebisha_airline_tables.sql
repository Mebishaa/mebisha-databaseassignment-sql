USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_crewflight;
DROP TABLE IF EXISTS mebisha_baggage;
DROP TABLE IF EXISTS mebisha_payment;
DROP TABLE IF EXISTS mebisha_crew;
DROP TABLE IF EXISTS mebisha_ticket;
DROP TABLE IF EXISTS mebisha_passenger;
DROP TABLE IF EXISTS mebisha_aircraft;
DROP TABLE IF EXISTS mebisha_flight;
DROP TABLE IF EXISTS mebisha_route;
DROP TABLE IF EXISTS mebisha_airport;
GO

CREATE TABLE mebisha_airport (
    AirportID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE mebisha_route (
    RouteID INT PRIMARY KEY,
    Distance INT,
    OriginAirportID INT,
    DestinationAirportID INT
);

CREATE TABLE mebisha_flight (
    FlightID INT PRIMARY KEY,
    FlightNumber VARCHAR(10),
    DepartureTime DATETIME,
    ArrivalTime DATETIME,
    RouteID INT,
    AircraftID INT
);

CREATE TABLE mebisha_aircraft (
    AircraftID INT PRIMARY KEY,
    Model VARCHAR(50),
    Capacity INT
);

CREATE TABLE mebisha_passenger (
    PassengerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    PassportNo VARCHAR(20)
);

CREATE TABLE mebisha_ticket (
    TicketID INT PRIMARY KEY,
    SeatNo VARCHAR(5),
    TravelClass VARCHAR(20),
    BookingDate DATE,
    PassengerID INT,
    FlightID INT
);

CREATE TABLE mebisha_crew (
    CrewID INT PRIMARY KEY,
    Name VARCHAR(100),
    Role VARCHAR(50),
    Phone VARCHAR(20)
);

CREATE TABLE mebisha_payment (
    PaymentID INT PRIMARY KEY,
    Amount DECIMAL(10,2),
    Method VARCHAR(30),
    PaymentDate DATE,
    TicketID INT
);

CREATE TABLE mebisha_baggage (
    BaggageID INT PRIMARY KEY,
    Weight DECIMAL(10,2),
    BaggageType VARCHAR(30),
    TicketID INT
);

CREATE TABLE mebisha_crewflight (
    CrewID INT,
    FlightID INT,
    PRIMARY KEY (CrewID, FlightID)
);

GO
