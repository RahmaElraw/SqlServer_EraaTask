
USE EMPLOYEEBD;
ALTER TABLE Employees ADD salary DECIMAL(10,2);
-- 1- Select all columns from the "Employees" table.
SELECT * FROM Employees;

-- 2- Select only the "Name" and "Salary" columns from the "Employees" table.
SELECT name , salary FROM Employees;

-- 3- Select distinct values of the "DeptName" column from the "Employees" table.
SELECT DISTINCT DeptName FROM Employees;

-- 4- Select the top 5 records from the "Employees" table.
SELECT TOP 5 * FROM Employees;

-- 5- Select all records from the "Employees" table, ordered by the "Salary" column in descending order.
SELECT * FROM Employees ORDER BY salary DESC;

-- 6- Select the first 10 records from the "Employees" table, starting from the third record.
SELECT * FROM Employees
ORDER BY id 
OFFSET 2 ROWS FETCH NEXT 10 ROWS ONLY;

-- 7- Select the average salary from the "Employees" table. (search on it)
SELECT AVG(salary) AS AverageSalary FROM Employees;

-- 8- Select the maximum and minimum salaries from the "Employees" table. (search on it)
SELECT MAX(salary) AS MaxSalary , MIN(salary) AS Minsalary FROM Employees;

-- 9- Select the top 3 highest salaries from the "Employees" table.
SELECT TOP 3 salary 
FROM Employees
ORDER BY salary DESC;

-- 10- Select all records from the "Employees" table, ordered by "Name" in ascending order.
SELECT * FROM Employees ORDER BY name ASC;

-- 11-Select the first 5 records from the "Employees" table, starting from the second record, ordered by "Salary" in descending order.
SELECT * FROM Employees
ORDER BY salary DESC
OFFSET 1 ROWS FETCH NEXT 5 ROWS ONLY;

-- 12- Select the sum of all salaries from the "Employees" table. (search on it)
SELECT SUM(salary) AS SumOfSalaries FROM Employees;

-- 13- Select records from the "Employees" table where the "Salary" is between 40000 and 60000, ordered by "Salary" in ascending order.
SELECT * FROM Employees 
WHERE salary BETWEEN 40000 AND 60000
ORDER BY salary ASC;