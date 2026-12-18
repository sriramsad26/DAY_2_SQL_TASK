use Day2_Practice;
CREATE TABLE Student (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);
INSERT INTO Student VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);
SELECT * FROM Student;
SELECT DISTINCT Department FROM Student;
SELECT * FROM Student ORDER BY Age ASC;
SELECT * FROM Student limit 3;
SELECT * FROM Student WHERE Age > 18;
SELECT Department, Count(*) FROM  Student GROUP BY Department;
SELECT Department, COUNT(*) FROM Student;
SELECT Department, COUNT(*) AS StudentCount
FROM Student
GROUP BY Department
HAVING COUNT(*) > 0;
SELECT COUNT(*) FROM Student;
SELECT SUM(Marks) FROM Student;
SELECT AVG(Marks) FROM Student;
SELECT MIN(Marks) FROM Student;
SELECT MAX(Marks) FROM Student;
SELECT MAX(Marks) , MIN(Marks) FROM Student;
USE Day2_Practice;
CREATE TABLE Department(
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);
CREATE TABLE StudentDetail(
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT INTO Department (DeptID, DeptName)
VALUES
    (1, 'CSE'),
    (2, 'ECE'),
    (3, 'IT');
INSERT INTO StudentDetail(RollNo,Name,DeptID)
VALUES
(101,'MARAN',1),
(102,'LARAN',2),
(103,'SARAN',3);
INSERT INTO StudentDetails (RollNo, Name, DeptID)
VALUES (101, 'MARAN', 1);
INSERT INTO StudentDetails (RollNo, Name, DeptID)
VALUES (104, 'Arjun', 99);


