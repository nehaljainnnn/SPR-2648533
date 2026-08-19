USE INSURANCEDB;

DROP TABLE IF EXISTS Claim_Details;

CREATE TABLE Claim_Details (
    Claim_ID        INT,
    Claim_Date      DATE,
    Claim_Amount    DECIMAL(10,2),
    Claim_Status    VARCHAR(20),
    Policy_Number   VARCHAR(30),
    Policy_Status   VARCHAR(20),
    Customer_ID     INT,
    Customer_Name   VARCHAR(50),
    Customer_Phone  VARCHAR(15),
    Customer_Email  VARCHAR(50),
    Nominee_Names   VARCHAR(100)
);

INSERT INTO Claim_Details VALUES
(1, '2023-06-15', 45000,  'Approved', 'POL-2023-001', 'Active', 1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com', 'Rahul Roy, Meena Roy'),
(2, '2023-08-20', 120000, 'Pending',  'POL-2023-002', 'Active', 2, 'Rohan Das',     '9222333444', 'rohan@gmail.com',  'Seema Das'),
(3, '2023-10-05', 75000,  'Approved', 'POL-2023-003', 'Active', 3, 'Meera Iyer',    '9333444555', 'meera@gmail.com',  'Kumar Iyer'),
(4, '2024-01-12', 200000, 'Rejected', 'POL-2024-006', 'Active', 6, 'Aditya Nair',   '9666777888', 'aditya@gmail.com', 'Nair Senior'),
(5, '2024-04-22', 90000,  'Approved', 'POL-2024-009', 'Active', 1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com', 'Rahul Roy, Meena Roy');

SELECT * from Claim_Details;

CREATE TABLE UNF_Claim (
    Claim_ID       INT PRIMARY KEY,
    Claim_Date     DATE,
    Claim_Amount   DECIMAL(10,2),
    Claim_Status   VARCHAR(20),
    Policy_Number  VARCHAR(30),
    Policy_Status  VARCHAR(20),
    Customer_ID    INT,
    Customer_Name  VARCHAR(50),
    Customer_Phone VARCHAR(15),
    Customer_Email VARCHAR(50)
);

CREATE TABLE UNF_Nominee (
    Nominee_ID   INT PRIMARY KEY,
    Claim_ID     INT,
    Nominee_Name VARCHAR(50)
);

INSERT INTO UNF_Claim VALUES
(1, '2023-06-15', 45000,  'Approved', 'POL-2023-001', 'Active', 1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com'),
(2, '2023-08-20', 120000, 'Pending',  'POL-2023-002', 'Active', 2, 'Rohan Das',     '9222333444', 'rohan@gmail.com'),
(3, '2023-10-05', 75000,  'Approved', 'POL-2023-003', 'Active', 3, 'Meera Iyer',    '9333444555', 'meera@gmail.com'),
(4, '2024-01-12', 200000, 'Rejected', 'POL-2024-006', 'Active', 6, 'Aditya Nair',   '9666777888', 'aditya@gmail.com'),
(5, '2024-04-22', 90000,  'Approved', 'POL-2024-009', 'Active', 1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com');

INSERT INTO UNF_Nominee VALUES
(1, 1, 'Rahul Roy'),
(2, 1, 'Meena Roy'),
(3, 2, 'Seema Das'),
(4, 3, 'Kumar Iyer'),
(5, 4, 'Nair Senior'),
(6, 5, 'Rahul Roy');

truncate UNF_CLAIM;

INSERT INTO UNF_Claim VALUES
(1, '2023-06-15', 45000,  'Approved', 'POL-2023-001', 'Active', 1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com'),
(2, '2023-08-20', 120000, 'Pending',  'POL-2023-002', 'Active', 2, 'Rohan Das',     '9222333444', 'rohan@gmail.com'),
(3, '2023-10-05', 75000,  'Approved', 'POL-2023-003', 'Active', 3, 'Meera Iyer',    '9333444555', 'meera@gmail.com'),
(4, '2024-01-12', 200000, 'Rejected', 'POL-2024-006', 'Active', 6, 'Aditya Nair',   '9666777888', 'aditya@gmail.com'),
(5, '2024-04-22', 90000,  'Approved', 'POL-2024-009', 'Active', 1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com');

INSERT INTO UNF_Nominee VALUES
(1, 1, 'Rahul Roy'),
(2, 1, 'Meena Roy'),
(3, 2, 'Seema Das'),
(4, 3, 'Kumar Iyer'),
(5, 4, 'Nair Senior'),
(6, 5, 'Rahul Roy');

-- PROBLEM: Customer_Name, Customer_Phone, Customer_Email
--          depend on Customer_ID alone — NOT on Claim_ID
--          This is called a partial dependency
-- RULE: Every column must depend on the FULL primary key
-- SOLUTION: Move customer details to their own table

CREATE TABLE NF2_Customer (
    Customer_ID    INT PRIMARY KEY,
    Customer_Name  VARCHAR(50),
    Customer_Phone VARCHAR(15),
    Customer_Email VARCHAR(50)
);

CREATE TABLE NF2_Claim (
    Claim_ID      INT PRIMARY KEY,
    Claim_Date    DATE,
    Claim_Amount  DECIMAL(10,2),
    Claim_Status  VARCHAR(20),
    Policy_Number VARCHAR(30),
    Policy_Status VARCHAR(20),
    Customer_ID   INT
);

INSERT INTO NF2_Customer VALUES
(1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com'),
(2, 'Rohan Das',     '9222333444', 'rohan@gmail.com'),
(3, 'Meera Iyer',    '9333444555', 'meera@gmail.com'),
(6, 'Aditya Nair',   '9666777888', 'aditya@gmail.com');

INSERT INTO NF2_Claim VALUES
(1, '2023-06-15', 45000,  'Approved', 'POL-2023-001', 'Active', 1),
(2, '2023-08-20', 120000, 'Pending',  'POL-2023-002', 'Active', 2),
(3, '2023-10-05', 75000,  'Approved', 'POL-2023-003', 'Active', 3),
(4, '2024-01-12', 200000, 'Rejected', 'POL-2024-006', 'Active', 6),
(5, '2024-04-22', 90000,  'Approved', 'POL-2024-009', 'Active', 1);

CREATE TABLE NF3_Customer (
    Customer_ID    INT PRIMARY KEY,
    Customer_Name  VARCHAR(50),
    Customer_Phone VARCHAR(15),
    Customer_Email VARCHAR(50)
);

CREATE TABLE NF3_Policy (
    Policy_Number VARCHAR(30) PRIMARY KEY,
    Policy_Status VARCHAR(20),
    Customer_ID   INT,
    FOREIGN KEY (Customer_ID) REFERENCES NF3_Customer(Customer_ID)
);

CREATE TABLE NF3_Claim (
    Claim_ID      INT PRIMARY KEY,
    Claim_Date    DATE,
    Claim_Amount  DECIMAL(10,2),
    Claim_Status  VARCHAR(20),
    Policy_Number VARCHAR(30),
    FOREIGN KEY (Policy_Number) REFERENCES NF3_Policy(Policy_Number)
);

INSERT INTO NF3_Customer VALUES
(1, 'Ananya Roy',    '9111222333', 'ananya@gmail.com'),
(2, 'Rohan Das',     '9222333444', 'rohan@gmail.com'),
(3, 'Meera Iyer',    '9333444555', 'meera@gmail.com'),
(6, 'Aditya Nair',   '9666777888', 'aditya@gmail.com');

INSERT INTO NF3_Policy VALUES
('POL-2023-001', 'Active', 1),
('POL-2023-002', 'Active', 2),
('POL-2023-003', 'Active', 3),
('POL-2024-006', 'Active', 6),
('POL-2024-009', 'Active', 1);

INSERT INTO NF3_Claim VALUES
(1, '2023-06-15', 45000,  'Approved', 'POL-2023-001'),
(2, '2023-08-20', 120000, 'Pending',  'POL-2023-002'),
(3, '2023-10-05', 75000,  'Approved', 'POL-2023-003'),
(4, '2024-01-12', 200000, 'Rejected', 'POL-2024-006'),
(5, '2024-04-22', 90000,  'Approved', 'POL-2024-009');


INSERT INTO Claim_Details VALUES
(6, '2024-09-01', 50000, 'Pending', 'POL-2023-001',
 'Active', 1, 'Ananya Roy', '9111222333',
 'ananya@gmail.com', 'Rahul Roy');


INSERT INTO NF3_Claim VALUES
(6, '2024-09-01', 50000, 'Pending', 'POL-2023-001');

SELECT * FROM Claim_Details;
SELECT * FROM NF3_Claim;


UPDATE Claim_Details
SET Customer_Phone = '9000000001'
WHERE Customer_ID = 1;
SELECT * FROM Claim_Details;


UPDATE NF3_Customer
SET Customer_Phone = '9000000001'
WHERE Customer_ID = 1;
SELECT * FROM NF3_Claim;


DELETE FROM Claim_Details
WHERE Claim_ID = 2;
SELECT * FROM Claim_Details;

DELETE FROM NF3_Claim
WHERE Claim_ID = 2;
SELECT * FROM NF3_Claim;


SELECT Claim_ID, Claim_Amount, Claim_Status,
       Customer_Name, Customer_Phone, Policy_Number
FROM Claim_Details;


SELECT
    c.Claim_ID,
    c.Claim_Amount,
    c.Claim_Status,
    cu.Customer_Name,
    cu.Customer_Phone,
    p.Policy_Number,
    p.Policy_Status
FROM NF3_Claim c
JOIN NF3_Policy   p  ON c.Policy_Number = p.Policy_Number
JOIN NF3_Customer cu ON p.Customer_ID   = cu.Customer_ID;

