-- Note : Create the following dummy tables in MySQL Workbench using CREATE FUNCTION-
-- Table 1: Customers
-- Table 2: Orders
-- Table 3: Payments
-- Table 4: Employees
create database customers_db;
use customers_db;
create table Customers (
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(50),
City VARCHAR(50)
);
create table Orders (
OrderID INT PRIMARY KEY,
CustomerID INT,
OrderDate date,
Amount int
);
create table Payments (
PaymentID VARCHAR(10) PRIMARY KEY,
CustomerID int,
PaymentDate date,
Amount int
);
create table Employees (
EmployeeID INT PRIMARY KEY,
EmployeeName VARCHAR(50),
ManagerID int
);
INSERT INTO Customers VALUES
(1, 'John Smith', 'New York'),
(2, 'Mary Johnson', 'Chicago'),
(3, 'Peter Adams', 'Los Angeles'),
(4, 'Nancy Miller', 'Houstan'),
(5, 'Robert White', 'Miami');
INSERT INTO Orders VALUES
(101, 1, '2024-10-01', 250),
(102, 2, '2024-10-05', 300),
(103, 3, '2024-10-07', 150),
(104, 4, '2024-10-10', 450),
(105, 5, '2024-10-12', 400);
INSERT INTO Payments VALUES
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);
INSERT INTO Employees VALUES
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);

-- Question 1. Retrieve all customers who have placed at least one order.

select distinct c.*
from Customers c
join Orders o ON c. CustomerID = O. CustomerID;

-- Question 2. Retrieve all customers and their orders, including customers who have not placed any orders

select c.*, o.OrderID, o.OrderDate
from Customers c 
left join Orders o ON c. CustomerID = O. CustomerID;


-- Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknown customers.

select c.*, o.OrderID
from Customers c 
right join Orders o ON c. CustomerID = o.CustomerID;

-- Question 4. Display all customers and orders, whether matched or not.

select c.*, o.OrderID
from Customers c 
left join Orders o ON c.CustomerID = o.CustomerID 
UNION
select c.*, o.OrderID
from Customers c 
right join Orders o ON c.CustomerID = o.CustomerID; 


-- Question 5. Find customers who have not placed any orders.

select c.*
from Customers c 
left join orders o ON c.CustomerID = o.CustomerID
where o.CustomerID IS NULL;


-- Question 6. Retrieve customers who made payments but did not place any orders.

select p.CustomerID
from Payments p 
left join Orders o ON p.CustomerID = o.CustomerID
where o.CustomerID IS NULL;


-- Question 7. Generate a list of all possible combinations between Customers and Orders.

select c.CustomerName, o.OrderID
from Customers c 
CROSS JOIN Orders o;


-- Question 8. Show all customers along with order and payment amounts in one table.

select c.CustomerName, o.Amount AS
OrderAmount, p.Amount AS PaymentAmount
from Customers c 
left join Orders o ON c.CustomerID = o.CustomerID
left join Payments p ON c.CustomerID = p.CustomerID;


-- Question 9. Retrieve all customers who have both placed orders and made payments.

select DISTINCT c.*
from Customers c 
join Orders o ON c.CustomerID = o.CustomerID
join Payments p ON c.CustomerID = p.CustomerID;








