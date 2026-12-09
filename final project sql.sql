CREATE DATABASE UniversityDB;

USE UniversityDB;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students
(StudentID, FirstName, LastName, Email, EnrollmentDate)
VALUES
(1, 'Ami', 'Patel', 'ami03@gmail.com', '2023-01-15'),
(2, 'Smit', 'Patel', 'smitpatel23@gmail.com', '2023-02-20'),
(3, 'Pragati', 'Changela', 'pragatichangela12@gmail.com', '2023-03-10'),
(4, 'Priyani', 'Patel', 'priyanipatel89@gmail.com', '2023-04-05'),
(5, 'Aashvi', 'Jain', 'aashvijain67@gmail.com', '2023-05-12');

SELECT * FROM Students;
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Credits INT,
    DepartmentID INT
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    Grade VARCHAR(5),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Departments VALUES
(1, 'Computer Science', 'Block A'),
(2, 'Agriculture', 'Block B'),
(3, 'Biotechnology', 'Block C'),
(4, 'Management', 'Block D'),
(5, 'Commerce', 'Block E');

SELECT * FROM Departments;

INSERT INTO Courses VALUES
(101, 'Python Programming', 4, 1),
(102, 'Database Management', 3, 1),
(103, 'Agronomy', 4, 2),
(104, 'Biotechnology', 3, 3),
(105, 'Business Management', 3, 4);

SELECT * FROM Courses;
INSERT INTO Instructors VALUES
(1, 'Rahul', 'Shah', 'rahul.shah@university.com', 1),
(2, 'Neha', 'Patel', 'neha.patel@university.com', 2),
(3, 'Amit', 'Joshi', 'amit.joshi@university.com', 3),
(4, 'Priya', 'Mehta', 'priya.mehta@university.com', 4),
(5, 'Karan', 'Desai', 'karan.desai@university.com', 1);

SELECT * FROM Instructors;

INSERT INTO Enrollments VALUES
(1, 1, 101, '2023-01-15', 'A'),
(2, 2, 102, '2023-02-20', 'B'),
(3, 3, 103, '2023-03-10', 'A'),
(4, 4, 104, '2023-04-05', 'A'),
(5, 5, 105, '2023-05-12', 'B');

SELECT * FROM Enrollments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Instructors;

SELECT * FROM Departments;

SELECT * FROM Enrollments;

SELECT FirstName, LastName, Email
FROM Students;

UPDATE Students
SET Email = 'ami.patel@gmail.com'
WHERE StudentID = 1;

SELECT * FROM Students
WHERE StudentID = 1;

DELETE FROM Enrollments
WHERE StudentID = 5;

DELETE FROM Students
WHERE StudentID = 5;

SELECT * FROM Students;


SELECT * FROM Students
ORDER BY FirstName ASC;

SELECT COUNT(*) AS TotalStudents
FROM Students;

SELECT MAX(EnrollmentDate) AS LatestEnrollment
FROM Students;

SELECT MIN(EnrollmentDate) AS FirstEnrollment
FROM Students;

SELECT LastName, COUNT(*) AS Total
FROM Students
GROUP BY LastName;

SELECT LastName, COUNT(*) AS TotalStudents
FROM Students
GROUP BY LastName
HAVING COUNT(*) > 1;

SELECT
    Students.FirstName,
    Students.LastName,
    Enrollments.CourseID,
    Enrollments.Grade
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID;

SELECT
    Students.FirstName,
    Students.LastName,
    Enrollments.CourseID,
    Enrollments.Grade
FROM Students
LEFT JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID;

SELECT *
FROM Students
WHERE StudentID > (
    SELECT AVG(StudentID)
    FROM Students
);
SELECT UPPER(FirstName) AS UpperName
FROM Students;

SELECT LOWER(FirstName) AS LowerName
FROM Students;

SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Students;

SELECT NOW();
SELECT CURDATE();
SELECT FirstName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT
    FirstName,
    LastName,
    ROW_NUMBER() OVER (ORDER BY FirstName) AS RowNum
FROM Students;

SELECT
    FirstName,
    StudentID,
    RANK() OVER (ORDER BY StudentID) AS StudentRank
FROM Students;

SELECT
    FirstName,
    StudentID,
    DENSE_RANK() OVER (ORDER BY StudentID) AS DenseRank
FROM Students;

SELECT
    FirstName,
    StudentID,
    CASE
        WHEN StudentID <= 2 THEN 'Group A'
        WHEN StudentID <= 4 THEN 'Group B'
        ELSE 'Group C'
    END AS StudentGroup
FROM Students;

SELECT DISTINCT DepartmentID
FROM Courses;

SELECT *
FROM Students
LIMIT 3;

SELECT *
FROM Students
WHERE EnrollmentDate BETWEEN '2023-01-01' AND '2023-03-31';

SELECT
    Students.FirstName,
    Students.LastName,
    Courses.CourseName,
    Departments.DepartmentName,
    Enrollments.Grade
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
INNER JOIN Departments
ON Courses.DepartmentID = Departments.DepartmentID;