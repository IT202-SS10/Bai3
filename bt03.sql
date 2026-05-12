CREATE DATABASE HospitalFinance;
USE HospitalFinance;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO Departments
VALUES
(1, 'Noi'),
(2, 'Ngoai');

INSERT INTO Patients
VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');

INSERT INTO Invoices
VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT
    Departments.Dept_Name,
    COUNT(Invoices.Patient_ID) AS Total_Patients,
    SUM(Invoices.Amount) AS Total_Revenue
FROM Departments
JOIN Invoices
ON Departments.Dept_ID = Invoices.Dept_ID
GROUP BY Departments.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = 2000
WHERE Dept_Name = 'Noi';