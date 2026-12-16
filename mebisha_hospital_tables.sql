USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_prescriptionmedicine;
DROP TABLE IF EXISTS mebisha_doctorpatient;
DROP TABLE IF EXISTS mebisha_doctorspecialty;
DROP TABLE IF EXISTS mebisha_labtest;
DROP TABLE IF EXISTS mebisha_room;
DROP TABLE IF EXISTS mebisha_bill;
DROP TABLE IF EXISTS mebisha_prescription;
DROP TABLE IF EXISTS mebisha_appointment;
DROP TABLE IF EXISTS mebisha_patient;
DROP TABLE IF EXISTS mebisha_nurse;
DROP TABLE IF EXISTS mebisha_medicine;
DROP TABLE IF EXISTS mebisha_specialty;
DROP TABLE IF EXISTS mebisha_doctor;
DROP TABLE IF EXISTS mebisha_department;
GO

CREATE TABLE mebisha_department (
    DepartmentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE mebisha_doctor (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    DepartmentID INT
);

CREATE TABLE mebisha_specialty (
    SpecialtyID INT PRIMARY KEY,
    SpecialtyName VARCHAR(100)
);

CREATE TABLE mebisha_medicine (
    MedicineID INT PRIMARY KEY,
    Name VARCHAR(100),
    Price DECIMAL(10,2),
    ExpiryDate DATE
);

CREATE TABLE mebisha_nurse (
    NurseID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Shift VARCHAR(20),
    DepartmentID INT
);

CREATE TABLE mebisha_patient (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    Phone VARCHAR(20),
    AdmitDate DATE,
    RoomID INT
);

CREATE TABLE mebisha_appointment (
    AppointmentID INT PRIMARY KEY,
    AppointmentDate DATE,
    AppointmentTime TIME,
    Reason VARCHAR(200),
    DoctorID INT,
    PatientID INT
);

CREATE TABLE mebisha_prescription (
    PrescriptionID INT PRIMARY KEY,
    PrescribedDate DATE,
    Notes VARCHAR(200),
    AppointmentID INT
);

CREATE TABLE mebisha_bill (
    BillID INT PRIMARY KEY,
    BillDate DATE,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20),
    PatientID INT
);

CREATE TABLE mebisha_room (
    RoomID INT PRIMARY KEY,
    RoomNo VARCHAR(10),
    RoomType VARCHAR(20),
    Capacity INT
);

CREATE TABLE mebisha_labtest (
    TestID INT PRIMARY KEY,
    TestName VARCHAR(100),
    TestDate DATE,
    Result VARCHAR(200),
    Cost DECIMAL(10,2),
    PatientID INT
);

CREATE TABLE mebisha_doctorspecialty (
    DoctorID INT,
    SpecialtyID INT,
    PRIMARY KEY (DoctorID, SpecialtyID)
);

CREATE TABLE mebisha_doctorpatient (
    DoctorID INT,
    PatientID INT,
    PRIMARY KEY (DoctorID, PatientID)
);

CREATE TABLE mebisha_prescriptionmedicine (
    PrescriptionID INT,
    MedicineID INT,
    PRIMARY KEY (PrescriptionID, MedicineID)
);

GO
