-- Q1. Library Management System (SQL Server / T-SQL)
-- All tables are named mebisha_entityname

USE mebisha_db;
GO

-- Remove old versions of the tables (if they exist) so this script can be run again
DROP TABLE IF EXISTS mebisha_fine;
DROP TABLE IF EXISTS mebisha_reservation;
DROP TABLE IF EXISTS mebisha_loan;
DROP TABLE IF EXISTS mebisha_bookauthor;
DROP TABLE IF EXISTS mebisha_staff;
DROP TABLE IF EXISTS mebisha_member;
DROP TABLE IF EXISTS mebisha_author;
DROP TABLE IF EXISTS mebisha_book;
GO

-- 1. Book
CREATE TABLE mebisha_book (
    ISBN       VARCHAR(20)   NOT NULL PRIMARY KEY,
    Title      VARCHAR(200)  NOT NULL,
    Publisher  VARCHAR(100),
    Edition    VARCHAR(50),
    Price      DECIMAL(10,2)
);

-- 2. Author
CREATE TABLE mebisha_author (
    AuthorID   INT           NOT NULL PRIMARY KEY,
    Name       VARCHAR(100)  NOT NULL
);

-- 3. Bridge table: a book can have many authors, an author can write many books
CREATE TABLE mebisha_bookauthor (
    ISBN       VARCHAR(20)   NOT NULL,
    AuthorID   INT           NOT NULL,
    PRIMARY KEY (ISBN, AuthorID)
);

-- 4. Member
CREATE TABLE mebisha_member (
    MemberID   INT           NOT NULL PRIMARY KEY,
    Name       VARCHAR(100)  NOT NULL,
    Phone      VARCHAR(20),
    Email      VARCHAR(100)
);

-- 5. Staff
CREATE TABLE mebisha_staff (
    StaffID    INT           NOT NULL PRIMARY KEY,
    Name       VARCHAR(100)  NOT NULL,
    Role       VARCHAR(50)
);

-- 6. Loan (a member borrows a book; one staff issues it, one staff receives it back)
CREATE TABLE mebisha_loan (
    LoanID             INT         NOT NULL PRIMARY KEY,
    MemberID           INT         NOT NULL,
    ISBN               VARCHAR(20) NOT NULL,
    IssuedByStaffID    INT         NOT NULL,
    ReceivedStaffID    INT         NULL,      -- empty until the book is returned
    IssueDate          DATE        NOT NULL,
    DueDate            DATE        NOT NULL,
    ReturnDate         DATE        NULL       -- empty until the book is returned
);

-- 7. Reservation (a member reserves a book)
CREATE TABLE mebisha_reservation (
    ReservationID    INT          NOT NULL PRIMARY KEY,
    MemberID         INT          NOT NULL,
    ISBN             VARCHAR(20)  NOT NULL,
    ReservationDate  DATE         NOT NULL
);

-- 8. Fine (a late loan can get one fine; UNIQUE makes it one-to-one)
CREATE TABLE mebisha_fine (
    FineID     INT            NOT NULL PRIMARY KEY,
    LoanID     INT            NOT NULL UNIQUE,
    Amount     DECIMAL(10,2)  NOT NULL,
    PaidDate   DATE           NULL            -- empty until the fine is paid
);
GO
