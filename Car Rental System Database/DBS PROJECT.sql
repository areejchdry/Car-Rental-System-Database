create database final_project;
use final_project;
CREATE SCHEMA car_rental_system;
-----below are the tables accoding to the manangment system:
--------------------------------------------------------------------

--------------------------------------
---------TABLES
--------------------------------------
-- CUSTOMER TABLE
CREATE TABLE car_rental_system.Customer (
    Customer_id INT PRIMARY KEY,
    Name VARCHAR(100),
    Contact VARCHAR(20),
    Address VARCHAR(255)
);

-- CAR TABLE
CREATE TABLE car_rental_system.Car (
    Car_id INT PRIMARY KEY,
    Registration_number VARCHAR(20),
    Year_of_design INT,
    Model VARCHAR(50),
    Available VARCHAR(20),
    Color VARCHAR(20),
    cost_per_day DECIMAL(10,2)
);

-- EMPLOYEE TABLE
CREATE TABLE car_rental_system.Employee (
    Employee_id INT PRIMARY KEY,
    Name VARCHAR(100),
    Contact_number VARCHAR(20),
    Role VARCHAR(50)
);

-- EMPLOYEE-CUSTOMER ASSIGNMENT TABLE
CREATE TABLE car_rental_system.Employee_Customer (
    Employee_id INT,
    Customer_id INT,
    PRIMARY KEY (Employee_id, Customer_id),
    FOREIGN KEY (Employee_id) REFERENCES car_rental_system.Employee(Employee_id) ON DELETE CASCADE,
    FOREIGN KEY (Customer_id) REFERENCES car_rental_system.Customer(Customer_id) ON DELETE CASCADE
);


-- RENTALS TABLE
CREATE TABLE car_rental_system.Rentals (
    Rental_id INT PRIMARY KEY,
    Car_id INT,
    Customer_id INT,
    Total_cost DECIMAL(10, 2),
    Employee_id INT,
    Status VARCHAR(20),
    Start_date DATE,
    End_date DATE,
    FOREIGN KEY (Car_id) REFERENCES car_rental_system.Car(Car_id),
    FOREIGN KEY (Customer_id) REFERENCES car_rental_system.Customer(Customer_id),
    FOREIGN KEY (Employee_id) REFERENCES car_rental_system.Employee(Employee_id) ,
);

-- FEEDBACK TABLE
CREATE TABLE car_rental_system.Feedback (
    Feedback_id INT PRIMARY KEY,
    Customer_id INT,
    Rental_id INT,
    Comments VARCHAR(255),
    Rating INT,
    EditedByEmployee INT,
    EditTimestamp DATETIME,
    FOREIGN KEY (Customer_id) REFERENCES car_rental_system.Customer(Customer_id),
    FOREIGN KEY (Rental_id) REFERENCES car_rental_system.Rentals(Rental_id),
    FOREIGN KEY (EditedByEmployee) REFERENCES car_rental_system.Employee(Employee_id)
);
----------------------------------------------------------------------------------------------

--------------------------------------------
-----------INSERTING
--------------------------------------------
DELETE FROM car_rental_system.Feedback;
DELETE FROM car_rental_system.Rentals;
DELETE FROM car_rental_system.Employee_Customer;
DELETE FROM car_rental_system.Employee_Car;
DELETE FROM car_rental_system.Employee;
DELETE FROM car_rental_system.Customer;
DELETE FROM car_rental_system.Car;

-- Insert into Car
INSERT INTO car_rental_system.Car (car_id, registration_number, year_of_design, model, available, color, cost_per_day)
VALUES
(1, 'ABC123', 2019, 'Toyota Camry', 'TRUE', 'Black', 50),
(2, 'XYZ456', 2020, 'Honda Civic', 'TRUE', 'White', 70),
(3, 'DEF789', 2018, 'Ford Mustang', 'FALSE', 'Red', 80),
(4, 'GHI012', 2021, 'Tesla Model S', 'TRUE', 'Blue', 100),
(5, 'JKL345', 2017, 'Chevrolet Cruze', 'TRUE', 'Silver', 60);

-- Insert into Customer
INSERT INTO car_rental_system.Customer (customer_id, name, contact, address)
VALUES
(101, 'John Doe', '1234567890', '123 Main Street, City, Country'),
(102, 'Jane Smith', '9876543210', '456 Elm Street, City, Country'),
(103, 'Michael Johnson', '5551234567', '789 Oak Street, City, Country'),
(104, 'Emily Brown', '3339998888', '321 Pine Street, City, Country'),
(105, 'David Wilson', '7778889999', '654 Maple Street, City, Country');

-- Insert into Employee
INSERT INTO car_rental_system.Employee (employee_id, name, contact_number, role)
VALUES
(201, 'Employee 1', '1112223333', 'Manager'),
(202, 'Employee 2', '4445556666', 'Salesperson'),
(203, 'Employee 3', '7778889999', 'Driver'),
(204, 'Employee 4', '1234567890', 'Technician'),
(205, 'Employee 5', '9998887777', 'Manager');

-- Insert into Rentals
INSERT INTO car_rental_system.Rentals (rental_id, car_id, customer_id, total_cost, employee_id, status, start_date, end_date)
VALUES
(1, 1, 101, NULL, 201, 'Completed', '2025-04-01', '2025-04-05'),
(2, 3, 103, NULL, 202, 'Cancelled', '2025-04-02', '2025-04-03'),
(3, 5, 104, NULL, 203, 'Completed', '2025-04-04', '2025-04-08'),
(4, 2, 102, NULL, 204, 'Pending', '2025-04-01', '2025-04-02'),
(5, 4, 105, NULL, 205, 'Completed', '2025-04-06', '2025-04-07');

-- Insert into Feedback
INSERT INTO car_rental_system.Feedback (feedback_id, customer_id, rental_id, comments, rating, EditedByEmployee, EditTimestamp)
VALUES
(1, 101, 1, 'Great service!', 5, NULL, NULL),
(2, 103, 2, 'Car was not clean.', 2, NULL, NULL),
(3, 104, 3, 'Smooth ride.', 4, NULL, NULL),
(4, 102, 4, 'Waiting too long for response.', 3, NULL, NULL),
(5, 105, 5, 'Excellent experience overall.', 5, NULL, NULL);

--Insert into Employe-Customer
INSERT INTO car_rental_system.Employee_Customer (employee_id, customer_id)
VALUES
(201, 101),
(202, 103),
(203, 104),
(204, 102),
(205, 105);
---------------------------------------------------------------------------------------------------

----------------------------------------
---------JOINS AND QUESRIES
----------------------------------------

-- 1) Which customer fetched which model of car?
SELECT c.Name AS Customer_name, ca.Model
FROM car_rental_system.Customer c
JOIN car_rental_system.Rentals r ON c.Customer_id = r.Customer_id
JOIN car_rental_system.Car ca ON r.Car_id = ca.Car_id;

-- 2) Has a customer rented more than one car?
SELECT customer_id
FROM car_rental_system.Rentals
GROUP BY customer_id
HAVING COUNT(DISTINCT Car_id) > 1;

-- 3) Which cars are available?
SELECT Car_id, Registration_number, Year_of_design, Model, Color
FROM car_rental_system.Car
WHERE Available = 'TRUE';

-- 4) Which employee is assigned to which customers?
SELECT e.Name AS Employee_name, c.Name AS Customer_name
FROM car_rental_system.Employee e
JOIN car_rental_system.Employee_Customer ec ON e.Employee_id = ec.Employee_id
JOIN car_rental_system.Customer c ON ec.Customer_id = c.Customer_id;

-- 5) Highest and lowest rental costs per model
SELECT ca.Model, MAX(r.Total_cost) AS max_cost
FROM car_rental_system.Car ca
JOIN car_rental_system.Rentals r ON ca.Car_id = r.Car_id
GROUP BY ca.Model
ORDER BY max_cost DESC;

SELECT ca.Model, MIN(r.Total_cost) AS min_cost
FROM car_rental_system.Car ca
JOIN car_rental_system.Rentals r ON ca.Car_id = r.Car_id
GROUP BY ca.Model
ORDER BY min_cost ASC;

-- 6) Contact numbers of employees for each customer
SELECT c.Name AS Customer_name, e.Contact_number
FROM car_rental_system.Rentals r
JOIN car_rental_system.Employee e ON r.Employee_id = e.Employee_id
JOIN car_rental_system.Customer c ON r.Customer_id = c.Customer_id;

-- 7) Cars with good or bad ratings
SELECT ca.Model, AVG(f.Rating) AS avg_rating
FROM car_rental_system.Rentals r
JOIN car_rental_system.Car ca ON r.Car_id = ca.Car_id
JOIN car_rental_system.Feedback f ON r.Rental_id = f.Rental_id
GROUP BY ca.Model
HAVING AVG(f.Rating) >= 4;  -- good ratings

SELECT ca.Model, AVG(f.Rating) AS avg_rating
FROM car_rental_system.Rentals r
JOIN car_rental_system.Car ca ON r.Car_id = ca.Car_id
JOIN car_rental_system.Feedback f ON r.Rental_id = f.Rental_id
GROUP BY ca.Model
HAVING AVG(f.Rating) <= 2;  -- bad ratings

-- 8) Information of managers
SELECT *
FROM car_rental_system.Employee
WHERE Role = 'Manager';
---------------------------------------------------------------------------------------------


-----------------------------------------
--------------VIEWS
----------------------------------------
--1)manager in employee can fetch/view all data about the cars and customers.
--CREATE VIEW car_rental_system.ManagerView AS
--SELECT *
--FROM car_rental_system.Car JOIN car_rental_system.Customer ON Car.Customer_id = Customer.Customer_id;
--use final_project;
	--select*from car_rental_system.ManagerView;


--1)driver can view only the customer data which is allocate to it 
CREATE VIEW car_rental_system.DriverView AS
SELECT c.*
FROM car_rental_system.Employee e
JOIN car_rental_system.Employee_Customer ec ON e.Employee_id = ec.Employee_id
JOIN car_rental_system.Customer c ON ec.Customer_id = c.Customer_id
WHERE e.Role = 'Driver';

use final_project;
select*from car_rental_system.DriverView;

--2)customer can only see the infomation about available cars
CREATE VIEW car_rental_system.AvailableCars AS
SELECT Car_id, Registration_number, Year_of_design, Model, Available, Color
FROM car_rental_system.Car
WHERE Available = 'TRUE';

use final_project;
select*from car_rental_system.AvailableCars;

--3)customer/emplyee can see the feedback of cars
CREATE VIEW car_rental_system.CarFeedback AS
SELECT c.Model, f.Comments, f.Rating
FROM car_rental_system.Feedback f
JOIN car_rental_system.Rentals r ON f.Rental_id = r.Rental_id
JOIN car_rental_system.Car c ON r.Car_id = c.Car_id;

use final_project;
SELECT *FROM car_rental_system.CarFeedback;


--4)employee can see the rental_status of the cars
CREATE  VIEW car_rental_system.RentalStatus AS
SELECT c.Model, r.Status
FROM car_rental_system.Car c
JOIN car_rental_system.Rentals r ON c.Car_id = r.Car_id;

use final_project;
SELECT *FROM car_rental_system.RentalStatus;
----------------------------------------------------------------------------------------


-------------------------------------------
----------TRIGGERS
-------------------------------------------

USE final_project;
-- Creating the trigger
-- 1)Create SQL trigger to prevent employees from editing feedback
CREATE TRIGGER prevent_employee_to_edit_data
ON car_rental_system.Feedback
INSTEAD OF UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE EditedByEmployee IS NOT NULL)
    BEGIN
        RAISERROR ('Employees are not allowed to edit feedback.It is against the Rules.',16,1)
        ROLLBACK TRANSACTION
        RETURN
    END
    ELSE
    BEGIN
        UPDATE car_rental_system.Feedback
        SET comments = inserted.comments,
            Rating = inserted.Rating,
            EditedByEmployee = inserted.EditedByEmployee,
            EditTimestamp = inserted.EditTimestamp
        FROM inserted
        WHERE car_rental_system.Feedback.Customer_id = inserted.Customer_id
              AND car_rental_system.Feedback.Rental_id = inserted.Rental_id
    END
END;
---2)Automated Cost Calculation Trigger
-- -------------------------------
CREATE OR ALTER TRIGGER AutoCalculateRentalCost
ON car_rental_system.Rentals
AFTER INSERT, UPDATE
AS
BEGIN
    UPDATE r
    SET r.Total_cost = DATEDIFF(day, r.Start_date, r.End_date) * c.cost_per_day
    FROM car_rental_system.Rentals r
    INNER JOIN car_rental_system.Car c ON r.Car_id = c.Car_id
    WHERE r.Start_date IS NOT NULL
      AND r.End_date IS NOT NULL;
END;


---3)if customer book a car the that car status will be un available for other users
CREATE OR ALTER TRIGGER UpdateCarAvailabilityAfterRental
ON car_rental_system.Rentals
AFTER INSERT
AS
BEGIN
    UPDATE Car
    SET Available = 'FALSE'
    FROM car_rental_system.Car
    INNER JOIN inserted i ON Car.Car_id = i.Car_id
    WHERE Car.Available = 'TRUE';
END;

--4) if new feedback is added by customer then system will generate the message about this

CREATE TRIGGER NotifyNewFeedback
ON car_rental_system.Feedback
AFTER INSERT
AS
BEGIN
    PRINT 'New feedback added.';
END;

---5)only managers in employee table can edit data about cars
CREATE  TRIGGER RestrictRentalDataEdit
ON car_rental_system.Rentals
AFTER UPDATE
AS
BEGIN
    -- Check if the updating employee is a manager
    IF NOT EXISTS (
        SELECT 1
        FROM inserted i
        JOIN car_rental_system.Employee e ON e.Employee_id = i.Employee_id
        WHERE e.Role = 'Manager'
    )
    BEGIN
        RAISERROR ('Only managers are allowed to edit rental data.', 16, 1);
        ROLLBACK TRANSACTION; 
        RETURN;
    END;
END;
---------------------------------------------------------------------------------------


--------------------------------------
--------CHECKING TRIGGERS 1
--------------------------------------

--1)if employee tried to change feedback
UPDATE car_rental_system.Feedback
SET Comments = 'Updated by employee', Rating = 4, EditedByEmployee = 202, EditTimestamp = GETDATE()
WHERE Feedback_id = 2;



--2)if person wnt to chnage feedbak
UPDATE car_rental_system.Feedback
SEt Comments='very bad',Rating=0,EditedByEmployee=NULL,EditTimestamp=GETDATE()
where Customer_id=103 And Rental_id=2;


--------------------------------------
--------CHECKING TRIGGERS 2
--------------------------------------
INSERT INTO car_rental_system.Rentals (rental_id, car_id, customer_id, total_cost, employee_id, status, start_date, end_date)
VALUES (8, 1, 101, NULL, 201, 'Pending', '2025-05-01', '2025-05-04');

SELECT Rental_id, Car_id, Start_date, End_date, Total_cost
FROM car_rental_system.Rentals
WHERE Rental_id = 8;

UPDATE car_rental_system.Rentals
SET End_date = '2025-05-06'
WHERE Rental_id = 8;

SELECT Rental_id, Car_id, Start_date, End_date, Total_cost
FROM car_rental_system.Rentals
WHERE Rental_id = 8;


--------------------------------------
--------CHECKING TRIGGERS 3
--------------------------------------
UPDATE car_rental_system.Car
SET Available = 'TRUE'
WHERE Car_id = 2;

SELECT Car_id, Model, Available
FROM car_rental_system.Car
WHERE Car_id = 2;

INSERT INTO car_rental_system.Rentals (rental_id, car_id, customer_id, total_cost, employee_id, status, start_date, end_date)
VALUES (10, 2, 102, NULL, 204, 'Pending', '2025-05-10', '2025-05-12');

SELECT Car_id, Model, Available
FROM car_rental_system.Car
WHERE Car_id = 2;

--------------------------------------
--------CHECKING TRIGGERS 4
--------------------------------------
-- correct testing for NotifyNewFeedback
INSERT INTO car_rental_system.Rentals (rental_id, car_id, customer_id, total_cost, employee_id, status, start_date, end_date)
VALUES (6, 2, 102, NULL, 204, 'Pending', '2025-04-09', '2025-04-10');

INSERT INTO car_rental_system.Feedback (Feedback_id, Customer_id, Rental_id, Comments, Rating, EditedByEmployee, EditTimestamp)
VALUES (6, 102, 8, 'This is test feedback', 4, NULL, NULL);

 --------------------------------------
--------CHECKING TRIGGERS 5
--------------------------------------
-- Example of updating with a manager employee
use final_project;
UPDATE car_rental_system.Rentals
SET Total_cost = 2000
WHERE Rental_id = 1; 

-- Example of updating with a non-manager employee
use final_project;
UPDATE car_rental_system.Rentals
SET Total_cost = 20000
WHERE Rental_id = 2;