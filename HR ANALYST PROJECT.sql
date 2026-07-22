create database HR_Analytics;
use HR_Analytics;
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    Location VARCHAR(50)
);
INSERT INTO Departments (DepartmentID, DepartmentName, Location)
VALUES
(1, 'HR', 'Chennai'),(2, 'IT', 'Bangalore'),(3, 'Finance', 'Hyderabad'),(4, 'Marketing', 'Mumbai'),(5, 'Sales', 'Pune'),
(6, 'Operations', 'Delhi'),(7, 'Admin', 'Chennai'),(8, 'Customer Support', 'Coimbatore'),(9, 'Research', 'Hyderabad'),
(10, 'Legal', 'Bangalore');
SELECT * FROM Departments;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    DepartmentID INT,
    JobRole VARCHAR(50),
    HireDate DATE,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
INSERT INTO Employees
(EmployeeID, EmployeeName, Gender, Age, DepartmentID, JobRole, HireDate)
VALUES
(101, 'Arun Kumar', 'Male', 28, 2, 'Data Analyst', '2022-01-15'),
(102, 'Priya Sharma', 'Female', 30, 1, 'HR Executive', '2021-06-10'),
(103, 'Rahul Verma', 'Male', 35, 3, 'Accountant', '2020-03-20'),
(104, 'Sneha Reddy', 'Female', 27, 4, 'Marketing Executive', '2023-02-01'),
(105, 'Vikram Singh', 'Male', 32, 5, 'Sales Executive', '2019-08-12'),
(106, 'Meena Iyer', 'Female', 29, 6, 'Operations Executive', '2022-11-18'),
(107, 'Karthik Raj', 'Male', 31, 7, 'Admin Officer', '2021-09-25'),
(108, 'Divya Nair', 'Female', 26, 8, 'Customer Support Executive', '2023-04-14'),
(109, 'Sanjay Patel', 'Male', 34, 9, 'Research Analyst', '2020-12-05'),
(110, 'Anjali Gupta', 'Female', 29, 10, 'Legal Advisor', '2022-07-30');
SELECT * FROM Employees;
CREATE TABLE Salary (
    SalaryID INT PRIMARY KEY,
    EmployeeID INT,
    BasicSalary DECIMAL(10,2),
    Bonus DECIMAL(10,2),
    TotalSalary DECIMAL(10,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
INSERT INTO Salary
(SalaryID, EmployeeID, BasicSalary, Bonus, TotalSalary)
VALUES
(1, 101, 55000, 5000, 60000),(2, 102, 45000, 4000, 49000),(3, 103, 60000, 6000, 66000),(4, 104, 50000, 5000, 55000),
(5, 105, 52000, 7000, 59000),(6, 106, 48000, 3000, 51000),(7, 107, 40000, 4000, 44000),(8, 108, 42000, 3500, 45500),
(9, 109, 65000, 8000, 73000),(10, 110, 70000, 10000, 80000);
SELECT * FROM Salary;
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EmployeeID INT,
    Month VARCHAR(20),
    DaysPresent INT,
    DaysAbsent INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
INSERT INTO Attendance
(AttendanceID, EmployeeID, Month, DaysPresent, DaysAbsent)
VALUES
(1, 101, 'January', 25, 1),(2, 102, 'January', 24, 2),(3, 103, 'January', 26, 0),(4, 104, 'January', 23, 3),
(5, 105, 'January', 25, 1),(6, 106, 'January', 22, 4),(7, 107, 'January', 24, 2),(8, 108, 'January', 21, 5),
(9, 109, 'January', 26, 0),(10, 110, 'January', 25, 1);
SELECT * FROM Attendance;
CREATE TABLE Performance (
    PerformanceID INT PRIMARY KEY,
    EmployeeID INT,
    Rating INT,
    PromotionStatus VARCHAR(20),
    TrainingHours INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
INSERT INTO Performance
(PerformanceID, EmployeeID, Rating, PromotionStatus, TrainingHours)
VALUES
(1, 101, 5, 'Promoted', 25),(2, 102, 4, 'Not Promoted', 15),(3, 103, 5, 'Promoted', 30),(4, 104, 3, 'Not Promoted', 10),
(5, 105, 4, 'Promoted', 20),(6, 106, 3, 'Not Promoted', 12),(7, 107, 4, 'Not Promoted', 18),(8, 108, 3, 'Not Promoted', 15),
(9, 109, 5, 'Promoted', 35),(10, 110, 5, 'Promoted', 28);
SELECT * FROM Performance;
SELECT DISTINCT JobRole FROM Employees;
SELECT * FROM Employees WHERE Age > 30;
SELECT * FROM Employees WHERE DepartmentID = 1;
SELECT e.EmployeeName, s.TotalSalary FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID WHERE s.TotalSalary > 50000;
SELECT * FROM Employees WHERE DepartmentID IN (1,2,3);
SELECT * FROM Employees WHERE Age BETWEEN 25 AND 30;
SELECT * FROM Employees WHERE EmployeeName LIKE 'A%';
SELECT * FROM Employees WHERE EmployeeName LIKE '%a';
SELECT * FROM Employees ORDER BY Age DESC;
SELECT COUNT(*) AS Total_Employees FROM Employees;
SELECT MAX(TotalSalary) AS Highest_Salary FROM Salary;
SELECT MIN(TotalSalary) AS Lowest_Salary FROM Salary;
SELECT AVG(TotalSalary) AS Average_Salary FROM Salary;
SELECT SUM(TotalSalary) AS Total_Salary_Expense FROM Salary;
SELECT Gender, COUNT(*) AS Employee_Count FROM Employees GROUP BY Gender;
SELECT e.Gender, AVG(s.TotalSalary) AS Avg_Salary FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID GROUP BY e.Gender;
SELECT DepartmentID, COUNT(*) AS Employee_Count FROM Employees GROUP BY DepartmentID;
SELECT DepartmentID, AVG(Age) AS Average_Age FROM Employees GROUP BY DepartmentID;
SELECT e.DepartmentID, SUM(s.TotalSalary) AS Total_Department_Salary FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID GROUP BY e.DepartmentID;
SELECT e.DepartmentID, AVG(s.TotalSalary) AS Average_Salary FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID GROUP BY e.DepartmentID;
SELECT DepartmentID, COUNT(*) AS Employee_Count FROM Employees GROUP BY DepartmentID HAVING COUNT(*) > 1;
SELECT e.DepartmentID, SUM(s.TotalSalary) AS Total_Salary FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID GROUP BY e.DepartmentID
HAVING SUM(s.TotalSalary) > 100000;
SELECT d.DepartmentName, COUNT(e.EmployeeID) AS Employee_Count FROM Departments d JOIN Employees e ON d.DepartmentID = e.DepartmentID GROUP BY d.DepartmentName;
SELECT e.EmployeeName, a.DaysAbsent FROM Employees e JOIN Attendance a ON e.EmployeeID = a.EmployeeID WHERE a.DaysAbsent > 2;
SELECT e.EmployeeName, d.DepartmentName, p.PromotionStatus FROM Employees e JOIN Departments d ON e.DepartmentID = d.DepartmentID JOIN Performance p
ON e.EmployeeID = p.EmployeeID WHERE p.PromotionStatus = 'Promoted';
SELECT e.EmployeeName, s.TotalSalary FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID WHERE s.TotalSalary > 
(
    SELECT AVG(TotalSalary)
    FROM Salary
);
 SELECT e.EmployeeName, s.TotalSalary FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID WHERE s.TotalSalary =
(
    SELECT MAX(TotalSalary)
    FROM Salary
);
SELECT MAX(TotalSalary) AS SecondHighestSalary FROM Salary WHERE TotalSalary <
(
    SELECT MAX(TotalSalary)
    FROM Salary
);
SELECT e.EmployeeName, p.Rating FROM Employees e JOIN Performance p ON e.EmployeeID = p.EmployeeID WHERE p.Rating =
(
    SELECT MAX(Rating)
    FROM Performance
);
SELECT e.EmployeeName,s.TotalSalary,
CASE
    WHEN s.TotalSalary >= 60000 THEN 'High Salary'
    WHEN s.TotalSalary BETWEEN 40000 AND 59999 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS Salary_Category FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID;
 SELECT e.EmployeeName,a.DaysPresent,
CASE
    WHEN a.DaysPresent >= 25 THEN 'Good Attendance'
    WHEN a.DaysPresent BETWEEN 20 AND 24 THEN 'Average Attendance'
    ELSE 'Poor Attendance'
END AS Attendance_Status FROM Employees e JOIN Attendance a ON e.EmployeeID = a.EmployeeID;
SELECT e.EmployeeName, s.TotalSalary,
RANK() OVER (ORDER BY s.TotalSalary DESC) AS Salary_Rank
FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID;
SELECT e.EmployeeName,s.TotalSalary,
ROW_NUMBER() OVER (ORDER BY s.TotalSalary DESC) AS RowNumber
FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID;
SELECT e.EmployeeName,s.TotalSalary,
DENSE_RANK() OVER (ORDER BY s.TotalSalary DESC) AS Salary_Rank
FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID;
SELECT *FROM
(
SELECT 
e.EmployeeName,
e.DepartmentID,
s.TotalSalary,
RANK() OVER
(PARTITION BY e.DepartmentID ORDER BY s.TotalSalary DESC) AS Ranks
FROM Employees e
JOIN Salary s
ON e.EmployeeID = s.EmployeeID
) x WHERE Ranks = 1;
SELECT e.EmployeeName,s.TotalSalary,
LAG(s.TotalSalary) OVER (ORDER BY s.TotalSalary) AS Previous_Salary
FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID;
SELECT e.EmployeeName,s.TotalSalary,
LEAD(s.TotalSalary) OVER (ORDER BY s.TotalSalary) AS Next_Salary
FROM Employees e JOIN Salary s ON e.EmployeeID = s.EmployeeID;