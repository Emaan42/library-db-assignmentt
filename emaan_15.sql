create database carshowroom_db;

CREATE TABLE Customers (
    CustomerID INT,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

CREATE TABLE Cars (
    CarID INT,
    Model VARCHAR(100),
    Brand VARCHAR(50),
    Year INT,
    Price DECIMAL(10,2),
    Color VARCHAR(30),
    InventoryCount INT
);

CREATE TABLE Sales (
    SaleID INT,
    CustomerID INT,
    CarID INT,
    SaleDate DATE,
    SalePrice DECIMAL(10,2),
    SalespersonID INT
);

CREATE TABLE Salespersons (
    SalespersonID INT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    HireDate DATE
);

CREATE TABLE ServiceRecords (
    RecordID INT,
    CarID INT,
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost DECIMAL(10,2),
    TechnicianID INT
);


INSERT INTO Customers (CustomerID, CustomerName, City, State, JoinDate) VALUES
(1, 'Ali Khan', 'Karachi', 'Sindh', '2022-01-10'),
(2, 'Sara Ahmed', 'Lahore', 'Punjab', '2022-02-15'),
(3, 'John Smith', 'Islamabad', 'ICT', '2022-03-20'),
(4, 'Ayesha Noor', 'Karachi', 'Sindh', '2022-04-25'),
(5, 'David Lee', 'Lahore', 'Punjab', '2022-05-30');

INSERT INTO Cars (CarID, Model, Brand, Year, Price, Color, InventoryCount) VALUES
(1, 'Corolla', 'Toyota', 2020, 30000, 'White', 5),
(2, 'Camry', 'Toyota', 2021, 35000, 'Black', 4),
(3, 'Yaris', 'Toyota', 2019, 28000, 'Blue', 6),
(4, 'Fortuner', 'Toyota', 2022, 55000, 'Grey', 3),
(5, 'Prado', 'Toyota', 2023, 85000, 'White', 2),
(6, 'Supra', 'Toyota', 2023, 120000, 'Red', 1),
(7, 'Civic', 'Honda', 2021, 32000, 'Silver', 4),
(8, 'City', 'Honda', 2020, 25000, 'Blue', 3),
(9, 'Accord', 'Honda', 2022, 40000, 'White', 2);

INSERT INTO Salespersons (SalespersonID, Name, Department, HireDate) VALUES
(1, 'Imran Ali', 'Sales', '2021-01-05'),
(2, 'Fatima Zahra', 'Sales', '2021-02-10'),
(3, 'Ahmed Raza', 'Sales', '2021-03-15');

INSERT INTO Sales (SaleID, CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, 1, '2023-02-01', 30000, 1),
(2, 2, 1, '2023-02-02', 30000, 1),
(3, 3, 1, '2023-02-03', 30000, 1),
(4, 4, 1, '2023-02-04', 30000, 1),
(5, 5, 1, '2023-02-05', 30000, 1),
(6, 1, 1, '2023-02-06', 30000, 1),
(7, 2, 1, '2023-02-07', 30000, 1),
(8, 3, 1, '2023-02-08', 30000, 1),
(9, 4, 1, '2023-02-09', 30000, 1),
(10, 5, 1, '2023-02-10', 30000, 1),
(11, 1, 1, '2023-02-11', 30000, 1),
(12, 2, 2, '2023-02-12', 35000, 2),
(13, 3, 3, '2023-02-13', 28000, 2),
(14, 4, 4, '2023-02-14', 55000, 2),
(15, 5, 5, '2023-02-15', 85000, 2),
(16, 1, 6, '2023-02-16', 120000, 3),
(17, 2, 7, '2023-02-17', 32000, 3),
(18, 3, 8, '2023-02-18', 25000, 3),
(19, 4, 9, '2023-02-19', 40000, 3),
(20, 5, 2, '2023-02-20', 35000, 3),
(21, 1, 3, '2023-02-21', 28000, 3),
(22, 2, 5, '2023-03-01', 85000, 3),
(23, 3, 6, '2023-04-01', 120000, 3);

INSERT INTO ServiceRecords (RecordID, CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, 1, '2023-05-10', 'Oil Change', 5000, 101),
(2, 2, '2023-05-15', 'Tire Rotation', 3000, 102),
(3, 3, '2023-06-20', 'Brake Service', 8000, 103),
(4, 4, '2023-07-25', 'Engine Repair', 15000, 104),
(5, 5, '2023-08-05', 'Battery Replacement', 7000, 105);


SELECT COUNT(*) AS total_customers
FROM Customers;

SELECT AVG(SalePrice) AS average_sale_price
FROM Sales;

SELECT *
FROM Sales
ORDER BY SalePrice DESC
LIMIT 1;

SELECT SUM(InventoryCount) AS total_inventory
FROM Cars;

SELECT MIN(SaleDate) AS earliest_sale,
       MAX(SaleDate) AS latest_sale
FROM Sales;


SELECT Brand, COUNT(DISTINCT Model) AS model_count
FROM Cars
GROUP BY Brand;

SELECT SalespersonID, SUM(SalePrice) AS total_sales_amount
FROM Sales
GROUP BY SalespersonID;

SELECT CarID, AVG(SalePrice) AS average_sale_price
FROM Sales
GROUP BY CarID;

SELECT ServiceType, AVG(Cost) AS average_service_cost
FROM ServiceRecords
GROUP BY ServiceType;

SELECT Brand, Color, COUNT(*) AS car_count
FROM Cars
GROUP BY Brand, Color;


SELECT Brand, COUNT(DISTINCT Model) AS model_count
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5;

SELECT CarID, COUNT(*) AS times_sold
FROM Sales
GROUP BY CarID
HAVING COUNT(*) > 10;

SELECT SalespersonID, AVG(SalePrice) AS avg_sale_price
FROM Sales
GROUP BY SalespersonID
HAVING AVG(SalePrice) > 50000;

SELECT DATE_TRUNC('month', SaleDate) AS sale_month, COUNT(*) AS sales_count
FROM Sales
GROUP BY sale_month
HAVING COUNT(*) > 20;

SELECT ServiceType, AVG(Cost) AS avg_cost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;


