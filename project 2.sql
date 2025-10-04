CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(255),
    LastName VARCHAR(255),
    Email VARCHAR(255),
    RegistrationDate DATE
);
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);


INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES 
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

1.	INNER JOIN: Retrieve all orders and customer details where orders exist
SELECT * FROM Orders INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

2.	LEFT JOIN: Retrieve all customers and their corresponding orders (if any)
SELECT * FROM Customers LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

3.	RIGHT JOIN: Retrieve all orders and their corresponding customers (if any)
SELECT * FROM Orders RIGHT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

4.	FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching
SELECT * FROM Customers LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
UNION
SELECT * FROM Orders LEFT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

5.	Subquery: Find customers who placed orders worth more than the average amount
SELECT * FROM Customers WHERE CustomerID IN (
  SELECT CustomerID FROM Orders WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

6.	Subquery: Find employees with salaries above the average salary
SELECT * FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);

7.	Extract year and month from OrderDate
SELECT OrderID, 
       EXTRACT(YEAR FROM OrderDate) AS OrderYear,
       EXTRACT(MONTH FROM OrderDate) AS OrderMonth
FROM Orders;

8.	Calculate difference in days between OrderDate and current date
SELECT OrderID, OrderDate,
       DATEDIFF(CURRENT_DATE, OrderDate) AS DaysSinceOrder
FROM Orders;

9.	Format OrderDate to 'DD-MMM-YYYY
SELECT OrderID,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;


10.	Concatenate FirstName and LastName to form a full name
SELECT CustomerID, CONCAT(FirstName, ' ', LastName) AS FullName FROM Customers;

11.	Replace part of a string (e.g., replace 'John' with 'Jonathan')
SELECT 
  CustomerID, 
  REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName 
FROM Customers;

12.	Convert FirstName to uppercase and LastName to lowercase
SELECT 
  CustomerID, 
  UPPER(FirstName) AS FirstNameUpper, 
  LOWER(LastName) AS LastNameLower 
FROM Customers;

13.	Trim extra spaces from the Email field
SELECT 
  CustomerID, 
  TRIM(Email) AS CleanEmail 
FROM Customers;

14.	Calculate the running total of TotalAmount for each order
SELECT 
  OrderID, 
  CustomerID, 
  OrderDate, 
  TotalAmount,
  SUM(TotalAmount) OVER (ORDER BY OrderDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotal
FROM Orders;

15.	Rank orders based on TotalAmount using the RANK() function
SELECT 
  OrderID, 
  CustomerID, 
  TotalAmount,
  RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

16.	Assign a discount based on TotalAmount in orders
SELECT 
  OrderID, 
  CustomerID, 
  TotalAmount,
  CASE 
    WHEN TotalAmount > 1000 THEN '10% off'
    WHEN TotalAmount > 500 THEN '5% off'
    ELSE 'No discount'
  END AS Discount
FROM Orders;

17.	Categorize employees' salaries as high, medium, or low
SELECT 
  EmployeeID, 
  FirstName, 
  LastName, 
  Salary,
  CASE 
    WHEN Salary >= 60000 THEN 'High'
    WHEN Salary >= 40000 THEN 'Medium'
    ELSE 'Low'
  END AS SalaryCategory
FROM Employees;
