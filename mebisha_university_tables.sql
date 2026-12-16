USE mebisha_db;
GO

DROP TABLE IF EXISTS mebisha_prerequisite;
DROP TABLE IF EXISTS mebisha_exam;
DROP TABLE IF EXISTS mebisha_timetable;
DROP TABLE IF EXISTS mebisha_classroom;
DROP TABLE IF EXISTS mebisha_enrollment;
DROP TABLE IF EXISTS mebisha_course;
DROP TABLE IF EXISTS mebisha_teacher;
DROP TABLE IF EXISTS mebisha_student;
DROP TABLE IF EXISTS mebisha_program;
DROP TABLE IF EXISTS mebisha_department;
DROP TABLE IF EXISTS mebisha_faculty;
GO

CREATE TABLE mebisha_faculty (
    FacultyID INT PRIMARY KEY,
    FacultyName VARCHAR(100)
);

CREATE TABLE mebisha_department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    FacultyID INT,
    HeadTeacherID INT
);

CREATE TABLE mebisha_program (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100),
    Duration INT,
    DepartmentID INT
);

CREATE TABLE mebisha_student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    ProgramID INT
);

CREATE TABLE mebisha_teacher (
    TeacherID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    DepartmentID INT
);

CREATE TABLE mebisha_course (
    CourseID INT PRIMARY KEY,
    Title VARCHAR(100),
    Credits INT,
    DepartmentID INT,
    TeacherID INT
);

CREATE TABLE mebisha_enrollment (
    EnrollmentID INT PRIMARY KEY,
    Semester VARCHAR(20),
    Grade VARCHAR(5),
    StudentID INT,
    CourseID INT
);

CREATE TABLE mebisha_classroom (
    RoomID INT PRIMARY KEY,
    RoomNo VARCHAR(10),
    Capacity INT
);

CREATE TABLE mebisha_timetable (
    TimetableID INT PRIMARY KEY,
    DayName VARCHAR(15),
    StartTime TIME,
    EndTime TIME,
    RoomID INT,
    CourseID INT
);

CREATE TABLE mebisha_exam (
    ExamID INT PRIMARY KEY,
    ExamDate DATE,
    TotalMarks INT,
    CourseID INT
);

CREATE TABLE mebisha_prerequisite (
    CourseID INT,
    PrerequisiteID INT,
    PRIMARY KEY (CourseID, PrerequisiteID)
);

GO
