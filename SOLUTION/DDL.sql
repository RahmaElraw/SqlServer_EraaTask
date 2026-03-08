
CREATE DATABASE EMPLOYEEBD;
GO 
USE EMPLOYEEBD;
GO

-- 1- Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
CREATE TABLE Employees
(
id INT,
name VARCHAR(50),
salary DECIMAL(10,2)
);

-- 2- Add a new column named "Department" to the "Employees" table with data type varchar(50).
ALTER TABLE Employees ADD Department VARCHAR(50);

-- 3- Remove the "Salary" column from the "Employees" table.
ALTER TABLE Employees DROP COLUMN salary;

-- 4- Rename the "Department" column in the "Employees" table to "DeptName".
EXEC SP_RENAME 'Employees.Department' ,'DeptName' ,'column';

-- 5- Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
CREATE TABLE Projects
(
projectId INT,
projectName VARCHAR(50)
);

-- 6- Add a primary key constraint to the "Employees" table for the "ID" column.
ALTER TABLE Employees ALTER COLUMN id INT NOT NULL;
ALTER TABLE Employees ADD CONSTRAINT PK_EMP_ID PRIMARY KEY (id);

-- 7- Create a foreign key relationship between the "Employees" table (referencing "ID") and the "Projects" table (referencing "ProjectID").
ALTER TABLE Projects ALTER COLUMN projectId INT NOT NULL;
ALTER TABLE Projects ADD CONSTRAINT PK_PRO_ID PRIMARY KEY (projectId);
ALTER TABLE Employees ADD projectId INT;

ALTER TABLE Employees
ADD CONSTRAINT FK_Employees_Projects
FOREIGN KEY (projectId)
REFERENCES Projects(projectId);

-- 8- Remove the foreign key relationship between "Employees" and "Projects."
ALTER TABLE Employees DROP CONSTRAINT FK_Employees_Projects;

-- 9- Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE Employees ADD CONSTRAINT UQ_EMP_NAME UNIQUE(name);

-- 10- Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar)
CREATE TABLE Customers 
(
customerId INT,
firstName VARCHAR(50),
lastName VARCHAR(50),
email VARCHAR(50),
status VARCHAR(50)
);

-- 11- Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE Customers ADD CONSTRAINT UQ_CUSTOMERS_NAME UNIQUE(firstName,lastName);

-- 12- Add a default value of 'Active' for the "Status" column in the "Customers" table, where the default value should be applied when a new record is inserted.
ALTER TABLE Customers ADD CONSTRAINT DEFAULT_CUST_STATUS DEFAULT 'Active' FOR status

-- 13- Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE Orders 
(
orderId INT,
customerId INT,
orderDate DATETIME,
totalAmount DECIMAL(10,2)
);

-- 14- Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
ALTER TABLE Orders ADD CONSTRAINT CHECK_AMOUNT CHECK (totalAmount>0);

-- 15- Create a schema named "Sales" and move the "Orders" table into this schema.
CREATE SCHEMA Sales;
ALTER SCHEMA SALES TRANSFER dbo.Orders;

-- 16- Rename the "Orders" table to "SalesOrders."
EXEC SP_RENAME 'Sales.Orders' , 'SalesOrders';