create database StudentManagementSystem;
use StudentManagementSystem;
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(50)
);
CREATE TABLE Course(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);
Create TABLE Enrollment(
	StudentID INT,
	CourseID INT,
    Grade CHAR(2),
    PRIMARY KEY(StudentID, CourseID),
    FOREIGN KEY(StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY(CourseID) REFERENCES Course(CourseID)
);
INSERT INTO Student VALUES(1, 'RAVI',20,'CSE');
INSERT INTO Student VALUES(2, 'ANITHA',21,'ECE');
INSERT INTO Course VALUES(101, 'DBMS',4);
INSERT INTO Course VALUES(102, 'OS',3);
INSERT INTO Enrollment VALUES(1, 101,'A');
INSERT INTO Enrollment VALUES(2, 102,'B');
SELECT S.Name
FROM Student S
JOIN Enrollment E ON S.StudentID = E.StudentID
JOIN Course C ON E.CourseID = C.CourseID
WHERE C.CourseName = 'OS';
SELECT AVG(Age) FROM Student;


