USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_teachersubject;
DROP TABLE IF EXISTS mebisha_driver;
DROP TABLE IF EXISTS mebisha_fee;
DROP TABLE IF EXISTS mebisha_attendance;
DROP TABLE IF EXISTS mebisha_busroute;
DROP TABLE IF EXISTS mebisha_student;
DROP TABLE IF EXISTS mebisha_result;
DROP TABLE IF EXISTS mebisha_subject;
DROP TABLE IF EXISTS mebisha_guardian;
DROP TABLE IF EXISTS mebisha_section;
DROP TABLE IF EXISTS mebisha_class;
DROP TABLE IF EXISTS mebisha_teacher;
GO

CREATE TABLE mebisha_teacher (
    TeacherID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE mebisha_class (
    ClassID INT PRIMARY KEY,
    ClassName VARCHAR(30),
    ClassTeacherID INT
);

CREATE TABLE mebisha_section (
    SectionID INT PRIMARY KEY,
    SectionName VARCHAR(10),
    ClassID INT
);

CREATE TABLE mebisha_guardian (
    GuardianID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Relation VARCHAR(30)
);

CREATE TABLE mebisha_subject (
    SubjectID INT PRIMARY KEY,
    SubjectName VARCHAR(50)
);

CREATE TABLE mebisha_result (
    ResultID INT PRIMARY KEY,
    ExamName VARCHAR(50),
    Marks INT,
    SubjectID INT,
    StudentID INT
);

CREATE TABLE mebisha_student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100),
    BirthDate DATE,
    Phone VARCHAR(20),
    SectionID INT,
    GuardianID INT,
    RouteID INT
);

CREATE TABLE mebisha_busroute (
    RouteID INT PRIMARY KEY,
    RouteName VARCHAR(50),
    Stops VARCHAR(200),
    DriverID INT
);

CREATE TABLE mebisha_attendance (
    AttendanceID INT PRIMARY KEY,
    AttendanceDate DATE,
    Status VARCHAR(10),
    StudentID INT
);

CREATE TABLE mebisha_fee (
    FeeID INT PRIMARY KEY,
    Amount DECIMAL(10,2),
    PaidDate DATE,
    StudentID INT
);

CREATE TABLE mebisha_driver (
    DriverID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    LicenseNo VARCHAR(20)
);

CREATE TABLE mebisha_teachersubject (
    TeacherID INT,
    SubjectID INT,
    PRIMARY KEY (TeacherID, SubjectID)
);

GO
