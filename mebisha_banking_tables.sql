USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_customeraccount;
DROP TABLE IF EXISTS mebisha_repayment;
DROP TABLE IF EXISTS mebisha_guarantor;
DROP TABLE IF EXISTS mebisha_card;
DROP TABLE IF EXISTS mebisha_customer;
DROP TABLE IF EXISTS mebisha_loan;
DROP TABLE IF EXISTS mebisha_transaction;
DROP TABLE IF EXISTS mebisha_account;
DROP TABLE IF EXISTS mebisha_branch;
DROP TABLE IF EXISTS mebisha_employee;
GO

CREATE TABLE mebisha_employee (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100),
    Role VARCHAR(50),
    Phone VARCHAR(20),
    BranchID INT
);

CREATE TABLE mebisha_branch (
    BranchID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE mebisha_account (
    AccountID INT PRIMARY KEY,
    AccountNo VARCHAR(20),
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2),
    BranchID INT
);

CREATE TABLE mebisha_transaction (
    TransactionID INT PRIMARY KEY,
    TransactionType VARCHAR(20),
    Amount DECIMAL(10,2),
    TransactionDate DATE,
    AccountID INT
);

CREATE TABLE mebisha_loan (
    LoanID INT PRIMARY KEY,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(10,2),
    StartDate DATE,
    CustomerID INT
);

CREATE TABLE mebisha_customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Address VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE mebisha_card (
    CardID INT PRIMARY KEY,
    CardNumber VARCHAR(20),
    CardType VARCHAR(20),
    ExpiryDate DATE,
    AccountID INT
);

CREATE TABLE mebisha_guarantor (
    GuarantorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    LoanID INT
);

CREATE TABLE mebisha_repayment (
    RepaymentID INT PRIMARY KEY,
    DueDate DATE,
    Amount DECIMAL(10,2),
    Status VARCHAR(20),
    LoanID INT
);

CREATE TABLE mebisha_customeraccount (
    CustomerID INT,
    AccountID INT,
    PRIMARY KEY (CustomerID, AccountID)
);

GO
