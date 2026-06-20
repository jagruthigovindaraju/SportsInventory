create database sportsinventory;
use sportsinventory;
CREATE TABLE Equipment (
    EquipmentID INT PRIMARY KEY,
    EquipmentName VARCHAR(100),
    Category VARCHAR(50),
    Brand VARCHAR(50),
    Price DECIMAL(10, 2)
);
INSERT INTO Equipment (EquipmentID, EquipmentName, Category, Brand, Price) VALUES
(124, 'Basketball', 'Basketball', 'Spalding', 2075.00),
(235, 'Football', 'Football', 'Nike', 1660.00),
(346, 'Cricket Bat', 'Cricket', 'Adidas', 3320.00),
(457, 'Cricket Helmet', 'Cricket', 'Gray Nicolls', 4150.00),
(568, 'Cricket Ball', 'Cricket', 'Sanspareils Greenlands', 415.00),
(678, 'Football Kit', 'Football', 'Puma', 6640.00);
select  * from equipment ;
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Age INT,
    ContactNumber VARCHAR(20),
    Email VARCHAR(100)
);
INSERT INTO Customer (CustomerID, CustomerName, Age, ContactNumber, Email) VALUES
(1022, 'Salman', 25, '+1234567890', 'salman144@gmail.com'),
(2034, 'Janu rani', 30, '+1987654321', 'janu77@gmail.com'),
(3146, 'Jane Smith', 28, '+1555555555', 'smith23@gmail.com'),
(4258, 'Alice Johnson', 35, '+1777777777', 'johnsonalice@gmail.com');
select * from customer;
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    EquipmentID INT,
    CustomerID INT,
    QuantitySold INT,
    TotalPrice DECIMAL(10, 2),
    FOREIGN KEY (EquipmentID) REFERENCES Equipment(EquipmentID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
INSERT INTO Transactions 
(TransactionID, EquipmentID, CustomerID, QuantitySold, TotalPrice, PurchaseDate) VALUES
(101, 568, 2034, 2, 830.00, '2025-02-14'),
(201, 346, 1022, 1, 3320.00, '2025-02-18' ),
(301, 457, 3146, 1, 4150.00, '2025-02-23'),
(401, 678, 4258, 1, 6640.00, '2025-02-27'),
(501, 235, 1022, 3, 4980.00, '2025-03-02'),
(601, 124, 4258, 2, 4150.00, '2025-03-06'),
(701, 235, 5360, 3, 4980.00, '2025-03-09');
select * from transactions;

INSERT INTO Customer (CustomerID, CustomerName, Age, ContactNumber, Email) VALUES
(5360, 'Ramana', 26, '+9543678988', 'ramana414@gamil.com');
INSERT INTO Transactions (TransactionID, EquipmentID, CustomerID, QuantitySold, TotalPrice) VALUES
(801, 346, 2034, 2, 3320.00);
ALTER TABLE Transactions
ADD PurchaseDate date;
insert into transactions (PurchaseDate) values ('2025-02-14'),('2025-02-18'),('2025-02-23'),('2025-02-27'),('2025-03-02'),('2025-03-06'),('2025-03-09'),('2025-03-14');
ALTER TABLE transactions DROP COLUMN PurchaseDate;
DELETE FROM transactions
WHERE TransactionID BETWEEN 101 AND 801;
ALTER TABLE transactions
MODIFY PurchaseDate INT not NULL;
ALTER TABLE transactions
ADD PurchaseDate DATE;
select * from customer;
select * from equipment;
select * from transactions;

