
CREATE DATABASE CarRentalDB;

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    PhoneNumber VARCHAR(20),
    Address VARCHAR(255)
);

CREATE TABLE Location (
    LocationID INT PRIMARY KEY IDENTITY(1,1),
    LocationName VARCHAR(100) NOT NULL,
    Address VARCHAR(255),
    ContactNumber VARCHAR(20)
);

CREATE TABLE Car (
    CarID INT PRIMARY KEY IDENTITY(1,1),
    CarModel VARCHAR(100) NOT NULL,
    Manufacturer VARCHAR(100),
    Year INT,
    Color VARCHAR(50),
    RentalRate DECIMAL(10,2),
    Availability BIT DEFAULT 1,
    LocationID INT,
    FOREIGN KEY (LocationID) REFERENCES Location(LocationID)
);

CREATE TABLE Rental (
    RentalID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT NOT NULL,
    CustomerID INT NOT NULL,
    LocationID INT,
    RentalStartDate DATE NOT NULL,
    RentalEndDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CarID) REFERENCES Car(CarID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (LocationID) REFERENCES Location(LocationID)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    RentalID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (RentalID) REFERENCES Rental(RentalID)
);

CREATE TABLE Insurance (
    InsuranceID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT NOT NULL,
    InsuranceProvider VARCHAR(100),
    PolicyNumber VARCHAR(50),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (CarID) REFERENCES Car(CarID)
);

CREATE TABLE Reservation (
    ReservationID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT NOT NULL,
    CustomerID INT NOT NULL,
    ReservationDate DATE NOT NULL,
    PickupDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (CarID) REFERENCES Car(CarID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Maintenance (
    MaintenanceID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT NOT NULL,
    MaintenanceDate DATE,
    Description VARCHAR(255),
    Cost DECIMAL(10,2),
    FOREIGN KEY (CarID) REFERENCES Car(CarID)
);


INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address)
VALUES 
('John', 'Doe', 'john.doe@gmail.com', '0712345678', 'Nairobi'),
('Mary', 'Kamau', 'mary.k@gmail.com', '0723456789', 'Mombasa'),
('Ali', 'Omar', 'ali.omar@gmail.com', '0734567890', 'Kisumu'),
('Grace', 'Njeri', 'grace.n@gmail.com', '0745678901', 'Nakuru'),
('Kevin', 'Otieno', 'kevin.o@gmail.com', '0756789012', 'Eldoret');


INSERT INTO Location (LocationName, Address, ContactNumber)
VALUES 
('Nairobi Branch', 'Moi Avenue, Nairobi', '0700000001'),
('Mombasa Branch', 'Nkrumah Rd, Mombasa', '0700000002'),
('Kisumu Branch', 'Oginga Odinga St, Kisumu', '0700000003'),
('Nakuru Branch', 'Kenyatta Ave, Nakuru', '0700000004'),
('Eldoret Branch', 'Uganda Rd, Eldoret', '0700000005');


INSERT INTO Car (CarModel, Manufacturer, Year, Color, RentalRate, Availability, LocationID)
VALUES
('Corolla', 'Toyota', 2021, 'White', 4500.00, 1, 1),
('CX-5', 'Mazda', 2020, 'Red', 5500.00, 1, 2),
('Civic', 'Honda', 2022, 'Black', 5000.00, 1, 3),
('RAV4', 'Toyota', 2023, 'Blue', 6500.00, 1, 4),
('Demio', 'Mazda', 2019, 'Silver', 4000.00, 1, 5);


INSERT INTO Rental (CarID, CustomerID, LocationID, RentalStartDate, RentalEndDate, TotalAmount)
VALUES
(1, 1, 1, '2025-01-01', '2025-01-05', 18000.00),
(2, 2, 2, '2025-02-10', '2025-02-14', 22000.00),
(3, 3, 3, '2025-03-05', '2025-03-07', 10000.00),
(4, 4, 4, '2025-04-01', '2025-04-03', 13000.00),
(5, 5, 5, '2025-05-01', '2025-05-05', 16000.00);


INSERT INTO Payment (RentalID, PaymentDate, Amount, PaymentMethod)
VALUES
(1, '2025-01-02', 18000.00, 'Mpesa'),
(2, '2025-02-10', 22000.00, 'Credit Card'),
(3, '2025-03-06', 10000.00, 'Cash'),
(4, '2025-04-02', 13000.00, 'Mpesa'),
(5, '2025-05-02', 16000.00, 'Credit Card');


INSERT INTO Insurance (CarID, InsuranceProvider, PolicyNumber, StartDate, EndDate)
VALUES
(1, 'Jubilee', 'POL123', '2025-01-01', '2025-12-31'),
(2, 'Britam', 'POL456', '2025-02-01', '2026-01-31'),
(3, 'APA', 'POL789', '2025-03-01', '2026-02-28'),
(4, 'UAP', 'POL101', '2025-04-01', '2026-03-31'),
(5, 'CIC', 'POL112', '2025-05-01', '2026-04-30');


INSERT INTO Reservation (CarID, CustomerID, ReservationDate, PickupDate, ReturnDate)
VALUES
(1, 2, '2025-06-01', '2025-06-03', '2025-06-07'),
(2, 3, '2025-06-05', '2025-06-06', '2025-06-10'),
(3, 4, '2025-06-10', '2025-06-12', '2025-06-15'),
(4, 5, '2025-06-15', '2025-06-17', '2025-06-20'),
(5, 1, '2025-06-20', '2025-06-22', '2025-06-25');


INSERT INTO Maintenance (CarID, MaintenanceDate, Description, Cost)
VALUES
(1, '2025-03-01', 'Oil Change', 3000.00),
(2, '2025-03-15', 'Brake Pads Replacement', 8000.00),
(3, '2025-04-10', 'Tire Replacement', 12000.00),
(4, '2025-05-20', 'Engine Check', 5000.00),
(5, '2025-06-05', 'Battery Replacement', 7000.00);

SELECT * FROM Customer;

SELECT CarModel, Manufacturer, RentalRate 
FROM Car
WHERE Availability = 1;

SELECT R.RentalID, C.FirstName, C.LastName, Car.CarModel, R.TotalAmount
FROM Rental R
JOIN Customer C ON R.CustomerID = C.CustomerID
JOIN Car ON R.CarID = Car.CarID;

SELECT P.PaymentID, P.Amount, P.PaymentMethod, C.FirstName, C.LastName
FROM Payment P
JOIN Rental R ON P.RentalID = R.RentalID
JOIN Customer C ON R.CustomerID = C.CustomerID
WHERE C.FirstName = 'John';

UPDATE Customer
SET PhoneNumber = '0799999999'
WHERE CustomerID = 1;

UPDATE Car
SET Availability = 0
WHERE CarID = 1;

UPDATE Car
SET RentalRate = RentalRate * 1.10
WHERE Manufacturer = 'Toyota';

DELETE FROM Reservation
WHERE ReservationID = 5;

DELETE FROM Maintenance
WHERE Cost < 4000;

SELECT CarModel, Manufacturer, RentalRate
FROM Car
WHERE Availability = 1
ORDER BY RentalRate ASC;

SELECT FirstName, LastName, Address
FROM Customer
WHERE Address LIKE '%Nairobi%';

SELECT RentalID, TotalAmount, RentalStartDate, RentalEndDate
FROM Rental
WHERE TotalAmount > 15000
ORDER BY TotalAmount DESC;

SELECT 
    R.RentalID, 
    C.FirstName + ' ' + C.LastName AS CustomerName, 
    Car.CarModel, 
    Car.Manufacturer, 
    R.TotalAmount
FROM Rental R
JOIN Customer C ON R.CustomerID = C.CustomerID
JOIN Car ON R.CarID = Car.CarID;

SELECT 
    P.PaymentID,
    P.Amount,
    P.PaymentMethod,
    C.FirstName + ' ' + C.LastName AS CustomerName,
    Car.CarModel
FROM Payment P
JOIN Rental R ON P.RentalID = R.RentalID
JOIN Customer C ON R.CustomerID = C.CustomerID
JOIN Car ON R.CarID = Car.CarID;

SELECT 
    M.MaintenanceDate, 
    Car.CarModel, 
    M.Description, 
    M.Cost
FROM Maintenance M
JOIN Car ON M.CarID = Car.CarID;


SELECT FirstName, LastName
FROM Customer
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Rental
    GROUP BY CustomerID
    HAVING SUM(TotalAmount) > 15000
);


SELECT CarModel, Manufacturer
FROM Car
WHERE CarID NOT IN (SELECT CarID FROM Rental);

SELECT * 
FROM Rental
WHERE TotalAmount = (SELECT MAX(TotalAmount) FROM Rental);


UPDATE Car
SET RentalRate = RentalRate * 1.05
WHERE CarID IN (
    SELECT CarID
    FROM Rental
    GROUP BY CarID
    HAVING COUNT(RentalID) > 2
);

DELETE FROM Insurance
WHERE EndDate < '2025-01-01';

CREATE FUNCTION dbo.GetRentalDays(@StartDate DATE, @EndDate DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(DAY, @StartDate, @EndDate);
END;

SELECT 
    RentalID,
    dbo.GetRentalDays(RentalStartDate, RentalEndDate) AS RentalDuration
FROM Rental;

CREATE FUNCTION dbo.GetRentalsByCustomer(@CustomerID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        R.RentalID,
        C.FirstName,
        C.LastName,
        Car.CarModel,
        R.TotalAmount,
        R.RentalStartDate,
        R.RentalEndDate
    FROM Rental R
    JOIN Customer C ON R.CustomerID = C.CustomerID
    JOIN Car ON R.CarID = Car.CarID
    WHERE R.CustomerID = @CustomerID
);


SELECT * FROM dbo.GetRentalsByCustomer(1);
