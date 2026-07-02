CREATE DATABASE EmployeeManagement;
USE EmployeeManagement;

-- Create Department Table First
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL
);

-- Create Employee Table
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Age INT CHECK (Age > 18),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    JoinDate DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID) ON DELETE SET NULL
);

-- Create Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeID INT,
    Date DATE DEFAULT (CURRENT_DATE),
    Status ENUM('Present', 'Absent', 'Leave') NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID) ON DELETE CASCADE
);

-- Create Salary Table
CREATE TABLE Salary (
    SalaryID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeID INT,
    BasicSalary DECIMAL(10,2) NOT NULL,
    Bonus DECIMAL(10,2) DEFAULT 0.00,
    Deductions DECIMAL(10,2) DEFAULT 0.00,
    NetSalary DECIMAL(10,2) AS (BasicSalary + Bonus - Deductions) STORED,
    PayDate DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID) ON DELETE CASCADE
);

-- Insert Departments First
INSERT INTO Department (DepartmentName) VALUES ('IT'), ('HR'), ('Finance'), ('Marketing');

-- Insert Employees After Departments Exist
INSERT INTO Employee (Name, Age, DepartmentID, Salary)
VALUES ('Alice Johnson', 28, 1, 60000.00),
       ('Bob Smith', 35, 2, 50000.00),
       ('Charlie Davis', 40, 3, 70000.00);

-- Insert Attendance Records
INSERT INTO Attendance (EmployeeID, Status) VALUES (1, 'Present'), (2, 'Absent'), (3, 'Leave');

-- Insert Salary Records
INSERT INTO Salary (EmployeeID, BasicSalary, Bonus, Deductions)
VALUES (1, 60000.00, 5000.00, 2000.00),
       (2, 50000.00, 4000.00, 1000.00),
       (3, 70000.00, 6000.00, 2500.00);

-- Query to View Employee Details with Department Name
SELECT E.EmployeeID, E.Name, E.Age, D.DepartmentName, E.Salary, E.JoinDate
FROM Employee E
LEFT JOIN Department D ON E.DepartmentID = D.DepartmentID;

-- Query to View Employee Attendance
SELECT E.Name, A.Date, A.Status
FROM Employee E
JOIN Attendance A ON E.EmployeeID = A.EmployeeID;

-- Query to View Salary Details
SELECT E.Name, S.BasicSalary, S.Bonus, S.Deductions, S.NetSalary, S.PayDate
FROM Employee E
JOIN Salary S ON E.EmployeeID = S.EmployeeID;
