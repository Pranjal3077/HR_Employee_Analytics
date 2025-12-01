USE AdventureWorks2022;

--KPI 1 TOTAL EMPLOYEES
SELECT COUNT(*) 
    AS total_number_of_employees
    FROM HumanResources.Employee

--KPI 2 AVERAGE SALARY
SELECT  AVG(Rate)
    AS Average_Salary
    FROM HumanResources.EmployeePayHistory

--KPI 3 AVERAGE AGE OF EMPLOYEES
SELECT  AVG(DATEDIFF(YEAR, BirthDate, GETDATE()))
    AS Average_Age
    FROM HumanResources.Employee

--KPI 4 AVERAGE TENURE (YEARS AT COMPANY)
SELECT  AVG(DATEDIFF(YEAR, HireDate, GETDATE()))
    AS Average_Tenure
    FROM HumanResources.Employee

--KPI 5 TOTAL NUMBER OF DEPARTMENTS
SELECT COUNT(*) 
    AS total_number_of_departments
    FROM HumanResources.Department 

--KPI 6 Gender Distribution (Male vs Female)
SELECT Gender,
  COUNT(*)  
  AS total_employees
  FROM HumanResources.Employee
  GROUP BY Gender

--KPI 7: Employees by Department (Department-wise Distribution)
SELECT Name,
COUNT(*)
AS no_of_employees_in_each_department
FROM HumanResources.Department 
INNER JOIN HumanResources.EmployeeDepartmentHistory
ON HumanResources.Department.DepartmentID = HumanResources.EmployeeDepartmentHistory.DepartmentID
WHERE HumanResources.EmployeeDepartmentHistory.EndDate IS NULL
GROUP BY Name;

-- KPI 8: Average Salary by Department
SELECT 
    D.Name AS Department_Name,
    AVG(EPH.Rate) AS avg_salary_each_department
FROM HumanResources.EmployeePayHistory AS EPH
INNER JOIN HumanResources.EmployeeDepartmentHistory AS EDH
    ON EPH.BusinessEntityID = EDH.BusinessEntityID
INNER JOIN HumanResources.Department AS D
    ON EDH.DepartmentID = D.DepartmentID
WHERE EDH.EndDate IS NULL
GROUP BY D.Name;


--KPI 9 : Top 5 Job Titles with Most Employees
SELECT TOP 5 JobTitle,COUNT(JobTitle) AS total_employees 
FROM 
HumanResources.Employee AS E
INNER JOIN HumanResources.EmployeeDepartmentHistory AS EDH
ON E.BusinessEntityID=EDH.BusinessEntityID
WHERE EDH.EndDate IS NULL
GROUP BY JobTitle 

--KPI 10 — Salary Distribution by Job Title
SELECT Name, AVG(Rate) AS average_salary
FROM
HumanResources.EmployeePayHistory AS EPH
INNER JOIN HumanResources.Department AS E
ON EPH.BusinessEntityID=E.DepartmentID
INNER JOIN HumanResources.EmployeeDepartmentHistory AS EDH
ON EPH.BusinessEntityID = EDH.BusinessEntityID
WHERE EDH.EndDate IS NULL
GROUP BY Name

--KPI 11 — Promotion Rate(%)
SELECT 
(CAST(COUNT(*) AS FLOAT) /
(SELECT COUNT(*) FROM HumanResources.Employee)
    ) * 100 AS promotion_rate_percentage
FROM (
    SELECT BusinessEntityID
    FROM HumanResources.EmployeeDepartmentHistory
    GROUP BY BusinessEntityID
    HAVING COUNT(*) > 1
) AS promoted_employees;

SELECT AVG(Rate) AS average_salary_across_all_departments
FROM HumanResources.EmployeePayHistory;









       