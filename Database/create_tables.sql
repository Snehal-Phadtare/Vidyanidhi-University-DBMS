CREATE DATABASE Vidyanidhi_University;

USE Vidyanidhi_University;


-- College Table
CREATE TABLE College (
    College_ID INT PRIMARY KEY,
    College_Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200),
    Contact_No VARCHAR(15)
);


-- Degree Table
CREATE TABLE Degree (
    Degree_ID INT PRIMARY KEY,
    Degree_Name VARCHAR(100),
    Duration INT,
    Department VARCHAR(100)
);


-- Student Table
CREATE TABLE Student (
    Seat_No INT PRIMARY KEY,
    Student_Name VARCHAR(100),
    College_ID INT,
    Degree_ID INT,
    Year INT,

    FOREIGN KEY (College_ID)
    REFERENCES College(College_ID),

    FOREIGN KEY (Degree_ID)
    REFERENCES Degree(Degree_ID)
);


-- Subject Table
CREATE TABLE Subject (
    Subject_ID INT PRIMARY KEY,
    Subject_Name VARCHAR(100),
    Credits INT,
    Department VARCHAR(100)
);


-- Degree Subject Mapping
CREATE TABLE Degree_Subject (

    Degree_ID INT,
    Subject_ID INT,
    Semester INT,
    Section VARCHAR(10),

    PRIMARY KEY(Degree_ID, Subject_ID),

    FOREIGN KEY(Degree_ID)
    REFERENCES Degree(Degree_ID),

    FOREIGN KEY(Subject_ID)
    REFERENCES Subject(Subject_ID)
);


-- Student Subject Selection
CREATE TABLE Student_Subject (

    Seat_No INT,
    Subject_ID INT,
    Exam_Fee DECIMAL(10,2),

    PRIMARY KEY(Seat_No, Subject_ID),

    FOREIGN KEY(Seat_No)
    REFERENCES Student(Seat_No),

    FOREIGN KEY(Subject_ID)
    REFERENCES Subject(Subject_ID)
);



-- Examination Centre
CREATE TABLE Exam_Centre (

    Centre_ID INT PRIMARY KEY,
    Centre_Name VARCHAR(100),
    Address VARCHAR(200),
    Capacity INT
);



-- Exam Schedule
CREATE TABLE Exam_Schedule (

    Exam_ID INT PRIMARY KEY AUTO_INCREMENT,
    Centre_ID INT,
    Subject_ID INT,
    Exam_Date DATE,
    Exam_Time TIME,
    No_Of_Students INT,

    FOREIGN KEY(Centre_ID)
    REFERENCES Exam_Centre(Centre_ID),

    FOREIGN KEY(Subject_ID)
    REFERENCES Subject(Subject_ID)

);



-- Result Table
CREATE TABLE Result (

    Result_ID INT PRIMARY KEY AUTO_INCREMENT,
    Seat_No INT,
    Subject_ID INT,
    Marks INT,
    Grade VARCHAR(5),
    Result_Status VARCHAR(20),

    FOREIGN KEY(Seat_No)
    REFERENCES Student(Seat_No),

    FOREIGN KEY(Subject_ID)
    REFERENCES Subject(Subject_ID)

);



-- Payment Table

CREATE TABLE Payment (

    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Seat_No INT,
    Amount DECIMAL(10,2),
    Payment_Date DATE,
    Payment_Status VARCHAR(20),

    FOREIGN KEY(Seat_No)
    REFERENCES Student(Seat_No)

);