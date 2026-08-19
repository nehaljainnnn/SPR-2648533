DROP TABLE IF EXISTS Claim_Settlement;
DROP TABLE IF EXISTS Claim;
DROP TABLE IF EXISTS Premium_Payment;
DROP TABLE IF EXISTS Policy;
DROP TABLE IF EXISTS Insurance_Plan;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Agent;
DROP TABLE IF EXISTS Branch;

CREATE TABLE Branch (
    Branch_ID   INT PRIMARY KEY,
    Branch_Name VARCHAR(50) NOT NULL,
    Location    VARCHAR(50) NOT NULL
);

CREATE TABLE Agent (
    Agent_ID  INT PRIMARY KEY,
    Name      VARCHAR(50) NOT NULL,
    Phone     VARCHAR(15) UNIQUE,
    Email     VARCHAR(50) UNIQUE,
    Branch_ID INT,
    FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);

CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Name        VARCHAR(50)  NOT NULL,
    DOB         DATE,
    Address     VARCHAR(100),
    Phone       VARCHAR(15)  UNIQUE,
    Email       VARCHAR(50)  UNIQUE,
    Agent_ID    INT,
    FOREIGN KEY (Agent_ID) REFERENCES Agent(Agent_ID)
);

CREATE TABLE Insurance_Plan (
    Plan_ID         INT PRIMARY KEY,
    Plan_Name       VARCHAR(50)    NOT NULL,
    Coverage_Amount DECIMAL(10,2)  CHECK(Coverage_Amount > 0),
    Base_Premium    DECIMAL(10,2)  CHECK(Base_Premium > 0)
);

CREATE TABLE Policy (
    Policy_ID     INT PRIMARY KEY,
    Policy_Number VARCHAR(30)  UNIQUE NOT NULL,
    Issue_Date    DATE,
    Status        VARCHAR(20)  DEFAULT 'Active',
    Customer_ID   INT,
    Plan_ID       INT,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY (Plan_ID)     REFERENCES Insurance_Plan(Plan_ID)
);

CREATE TABLE Premium_Payment (
    Payment_ID     INT PRIMARY KEY,
    Amount         DECIMAL(10,2) CHECK(Amount > 0),
    Payment_Date   DATE,
    Payment_Mode   VARCHAR(20),
    Payment_Status VARCHAR(20) DEFAULT 'Pending',
    Policy_ID      INT,
    FOREIGN KEY (Policy_ID) REFERENCES Policy(Policy_ID)
);

CREATE TABLE Claim (
    Claim_ID     INT PRIMARY KEY,
    Claim_Date   DATE,
    Claim_Amount DECIMAL(10,2) CHECK(Claim_Amount > 0),
    Claim_Status VARCHAR(20)   DEFAULT 'Pending',
    Incident_Date DATE,
    Policy_ID    INT,
    FOREIGN KEY (Policy_ID) REFERENCES Policy(Policy_ID)
);

CREATE TABLE Claim_Settlement (
    Settlement_ID    INT PRIMARY KEY,
    Settlement_Date  DATE,
    Approved_Amount  DECIMAL(10,2),
    Payment_Status   VARCHAR(20) DEFAULT 'Pending',
    Remarks          VARCHAR(200),
    Claim_ID         INT,
    FOREIGN KEY (Claim_ID) REFERENCES Claim(Claim_ID)
);

INSERT INTO Branch VALUES (1, 'MG Road Branch',     'Bengaluru');
INSERT INTO Branch VALUES (2, 'Andheri Branch',     'Mumbai');
INSERT INTO Branch VALUES (3, 'Connaught Branch',   'Delhi');
INSERT INTO Branch VALUES (4, 'Anna Nagar Branch',  'Chennai');
INSERT INTO Branch VALUES (5, 'Banjara Hills Branch','Hyderabad');

INSERT INTO Agent VALUES (1, 'Rajesh Kumar',   '9901234567', 'rajesh@insure.com',  1);
INSERT INTO Agent VALUES (2, 'Priya Nair',     '9812345678', 'priya@insure.com',   1);
INSERT INTO Agent VALUES (3, 'Arjun Mehta',    '9723456789', 'arjun@insure.com',   2);
INSERT INTO Agent VALUES (4, 'Sneha Pillai',   '9634567890', 'sneha@insure.com',   3);
INSERT INTO Agent VALUES (5, 'Vikram Singh',   '9545678901', 'vikram@insure.com',  4);
INSERT INTO Agent VALUES (6, 'Divya Sharma',   '9456789012', 'divya@insure.com',   5);

INSERT INTO Customer VALUES (1, 'Ananya Roy',      '1995-04-12', '12 Park St, Bengaluru',   '9111222333', 'ananya@gmail.com',   1);
INSERT INTO Customer VALUES (2, 'Rohan Das',        '1988-11-23', '34 Lake Rd, Mumbai',       '9222333444', 'rohan@gmail.com',    3);
INSERT INTO Customer VALUES (3, 'Meera Iyer',       '2000-06-05', '56 Anna Nagar, Chennai',   '9333444555', 'meera@gmail.com',    5);
INSERT INTO Customer VALUES (4, 'Karan Malhotra',   '1979-02-17', '78 CP, Delhi',             '9444555666', 'karan@gmail.com',    4);
INSERT INTO Customer VALUES (5, 'Pooja Verma',      '1993-09-30', '90 Banjara, Hyderabad',    '9555666777', 'pooja@gmail.com',    6);
INSERT INTO Customer VALUES (6, 'Aditya Nair',      '1985-07-14', '22 Indiranagar, Bengaluru','9666777888', 'aditya@gmail.com',   2);
INSERT INTO Customer VALUES (7, 'Lakshmi Prasad',   '1991-12-01', '44 Jubilee, Hyderabad',    '9777888999', 'lakshmi@gmail.com',  6);
INSERT INTO Customer VALUES (8, 'Sameer Khan',      '1975-03-28', '66 Andheri, Mumbai',       '9888999000', 'sameer@gmail.com',   3);

INSERT INTO Insurance_Plan VALUES (1, 'Health Shield Basic',  500000.00,  800.00);
INSERT INTO Insurance_Plan VALUES (2, 'Health Shield Premium',1000000.00, 1500.00);
INSERT INTO Insurance_Plan VALUES (3, 'Life Secure Term',     2000000.00, 2000.00);
INSERT INTO Insurance_Plan VALUES (4, 'Motor Protect',         300000.00,  600.00);
INSERT INTO Insurance_Plan VALUES (5, 'Home Guard',            800000.00, 1200.00);

INSERT INTO Policy VALUES (1,  'POL-2023-001', '2023-01-10', 'Active',   1, 1);
INSERT INTO Policy VALUES (2,  'POL-2023-002', '2023-02-15', 'Active',   2, 3);
INSERT INTO Policy VALUES (3,  'POL-2023-003', '2023-03-20', 'Active',   3, 2);
INSERT INTO Policy VALUES (4,  'POL-2023-004', '2023-04-05', 'Lapsed',   4, 4);
INSERT INTO Policy VALUES (5,  'POL-2023-005', '2023-05-11', 'Active',   5, 5);
INSERT INTO Policy VALUES (6,  'POL-2024-006', '2024-01-18', 'Active',   6, 1);
INSERT INTO Policy VALUES (7,  'POL-2024-007', '2024-02-22', 'Active',   7, 2);
INSERT INTO Policy VALUES (8,  'POL-2024-008', '2024-03-30', 'Expired',  8, 3);
INSERT INTO Policy VALUES (9,  'POL-2024-009', '2024-06-01', 'Active',   1, 3);
INSERT INTO Policy VALUES (10, 'POL-2024-010', '2024-07-15', 'Active',   3, 4);

SELECT * FROM Agent;

-- Re-run all Agent inserts
INSERT IGNORE INTO Agent VALUES (1, 'Rajesh Kumar',  '9901234567', 'rajesh@insure.com', 1);
INSERT IGNORE INTO Agent VALUES (2, 'Priya Nair',    '9812345678', 'priya@insure.com',  1);
INSERT IGNORE INTO Agent VALUES (3, 'Arjun Mehta',   '9723456789', 'arjun@insure.com',  2);
INSERT IGNORE INTO Agent VALUES (4, 'Sneha Pillai',  '9634567890', 'sneha@insure.com',  3);
INSERT IGNORE INTO Agent VALUES (5, 'Vikram Singh',  '9545678901', 'vikram@insure.com', 4);
INSERT IGNORE INTO Agent VALUES (6, 'Divya Sharma',  '9456789012', 'divya@insure.com',  5);

-- Then re-run all Customer inserts
INSERT IGNORE INTO Customer VALUES (1, 'Ananya Roy',    '1995-04-12', '12 Park St, Bengaluru',    '9111222333', 'ananya@gmail.com',  1);
INSERT IGNORE INTO Customer VALUES (2, 'Rohan Das',     '1988-11-23', '34 Lake Rd, Mumbai',        '9222333444', 'rohan@gmail.com',   3);
INSERT IGNORE INTO Customer VALUES (3, 'Meera Iyer',    '2000-06-05', '56 Anna Nagar, Chennai',    '9333444555', 'meera@gmail.com',   5);
INSERT IGNORE INTO Customer VALUES (4, 'Karan Malhotra','1979-02-17', '78 CP, Delhi',              '9444555666', 'karan@gmail.com',   4);
INSERT IGNORE INTO Customer VALUES (5, 'Pooja Verma',   '1993-09-30', '90 Banjara, Hyderabad',     '9555666777', 'pooja@gmail.com',   6);
INSERT IGNORE INTO Customer VALUES (6, 'Aditya Nair',   '1985-07-14', '22 Indiranagar, Bengaluru', '9666777888', 'aditya@gmail.com',  2);
INSERT IGNORE INTO Customer VALUES (7, 'Lakshmi Prasad','1991-12-01', '44 Jubilee, Hyderabad',     '9777888999', 'lakshmi@gmail.com', 6);
INSERT IGNORE INTO Customer VALUES (8, 'Sameer Khan',   '1975-03-28', '66 Andheri, Mumbai',        '9888999000', 'sameer@gmail.com',  3);

SHOW WARNINGS;
SELECT * FROM Agent;
SELECT * FROM Branch;
SET FOREIGN_KEY_CHECKS = 0;

-- Reload ALL branches
INSERT IGNORE INTO Branch VALUES (1, 'MG Road Branch',      'Bengaluru');
INSERT IGNORE INTO Branch VALUES (2, 'Andheri Branch',      'Mumbai');
INSERT IGNORE INTO Branch VALUES (3, 'Connaught Branch',    'Delhi');
INSERT IGNORE INTO Branch VALUES (4, 'Anna Nagar Branch',   'Chennai');
INSERT IGNORE INTO Branch VALUES (5, 'Banjara Hills Branch','Hyderabad');

INSERT IGNORE INTO Agent VALUES (1, 'Rajesh Kumar',  '9901234567', 'rajesh@insure.com', 1);
INSERT IGNORE INTO Agent VALUES (2, 'Priya Nair',    '9812345678', 'priya@insure.com',  1);
INSERT IGNORE INTO Agent VALUES (3, 'Arjun Mehta',   '9723456789', 'arjun@insure.com',  2);
INSERT IGNORE INTO Agent VALUES (4, 'Sneha Pillai',  '9634567890', 'sneha@insure.com',  3);
INSERT IGNORE INTO Agent VALUES (5, 'Vikram Singh',  '9545678901', 'vikram@insure.com', 4);
INSERT IGNORE INTO Agent VALUES (6, 'Divya Sharma',  '9456789012', 'divya@insure.com',  5);

SET FOREIGN_KEY_CHECKS = 1;

SELECT * FROM Branch;
SELECT * FROM Agent;

SET FOREIGN_KEY_CHECKS = 0;

-- Customer
INSERT IGNORE INTO Customer VALUES (1, 'Ananya Roy',    '1995-04-12', '12 Park St, Bengaluru',    '9111222333', 'ananya@gmail.com',  1);
INSERT IGNORE INTO Customer VALUES (2, 'Rohan Das',     '1988-11-23', '34 Lake Rd, Mumbai',        '9222333444', 'rohan@gmail.com',   3);
INSERT IGNORE INTO Customer VALUES (3, 'Meera Iyer',    '2000-06-05', '56 Anna Nagar, Chennai',    '9333444555', 'meera@gmail.com',   5);
INSERT IGNORE INTO Customer VALUES (4, 'Karan Malhotra','1979-02-17', '78 CP, Delhi',              '9444555666', 'karan@gmail.com',   4);
INSERT IGNORE INTO Customer VALUES (5, 'Pooja Verma',   '1993-09-30', '90 Banjara, Hyderabad',     '9555666777', 'pooja@gmail.com',   6);
INSERT IGNORE INTO Customer VALUES (6, 'Aditya Nair',   '1985-07-14', '22 Indiranagar, Bengaluru', '9666777888', 'aditya@gmail.com',  2);
INSERT IGNORE INTO Customer VALUES (7, 'Lakshmi Prasad','1991-12-01', '44 Jubilee, Hyderabad',     '9777888999', 'lakshmi@gmail.com', 6);
INSERT IGNORE INTO Customer VALUES (8, 'Sameer Khan',   '1975-03-28', '66 Andheri, Mumbai',        '9888999000', 'sameer@gmail.com',  3);

-- Insurance Plan
INSERT IGNORE INTO Insurance_Plan VALUES (1, 'Health Shield Basic',   500000.00,  800.00);
INSERT IGNORE INTO Insurance_Plan VALUES (2, 'Health Shield Premium', 1000000.00, 1500.00);
INSERT IGNORE INTO Insurance_Plan VALUES (3, 'Life Secure Term',      2000000.00, 2000.00);
INSERT IGNORE INTO Insurance_Plan VALUES (4, 'Motor Protect',          300000.00,  600.00);
INSERT IGNORE INTO Insurance_Plan VALUES (5, 'Home Guard',             800000.00, 1200.00);

-- Policy
INSERT IGNORE INTO Policy VALUES (1,  'POL-2023-001', '2023-01-10', 'Active',   1, 1);
INSERT IGNORE INTO Policy VALUES (2,  'POL-2023-002', '2023-02-15', 'Active',   2, 3);
INSERT IGNORE INTO Policy VALUES (3,  'POL-2023-003', '2023-03-20', 'Active',   3, 2);
INSERT IGNORE INTO Policy VALUES (4,  'POL-2023-004', '2023-04-05', 'Lapsed',   4, 4);
INSERT IGNORE INTO Policy VALUES (5,  'POL-2023-005', '2023-05-11', 'Active',   5, 5);
INSERT IGNORE INTO Policy VALUES (6,  'POL-2024-006', '2024-01-18', 'Active',   6, 1);
INSERT IGNORE INTO Policy VALUES (7,  'POL-2024-007', '2024-02-22', 'Active',   7, 2);
INSERT IGNORE INTO Policy VALUES (8,  'POL-2024-008', '2024-03-30', 'Expired',  8, 3);
INSERT IGNORE INTO Policy VALUES (9,  'POL-2024-009', '2024-06-01', 'Active', 3 , 4);

INSERT IGNORE INTO Premium_Payment VALUES (1,  800.00,  '2023-01-10', 'Online', 'Paid',    1);
INSERT IGNORE INTO Premium_Payment VALUES (2,  2000.00, '2023-02-15', 'Cheque', 'Paid',    2);
INSERT IGNORE INTO Premium_Payment VALUES (3,  1500.00, '2023-03-20', 'Online', 'Paid',    3);
INSERT IGNORE INTO Premium_Payment VALUES (4,  600.00,  '2023-04-05', 'Cash',   'Failed',  4);
INSERT IGNORE INTO Premium_Payment VALUES (5,  1200.00, '2023-05-11', 'Online', 'Paid',    5);
INSERT IGNORE INTO Premium_Payment VALUES (6,  800.00,  '2024-01-18', 'Online', 'Paid',    6);
INSERT IGNORE INTO Premium_Payment VALUES (7,  1500.00, '2024-02-22', 'Cheque', 'Pending', 7);
INSERT IGNORE INTO Premium_Payment VALUES (8,  2000.00, '2024-03-30', 'Online', 'Paid',    8);
INSERT IGNORE INTO Premium_Payment VALUES (9,  2000.00, '2024-06-01', 'Online', 'Paid',    9);
INSERT IGNORE INTO Premium_Payment VALUES (10, 600.00,  '2024-07-15', 'Cash',   'Paid',    10);

INSERT IGNORE INTO Claim VALUES (1, '2023-06-15', 45000.00,  'Approved', '2023-06-10', 1);
INSERT IGNORE INTO Claim VALUES (2, '2023-08-20', 120000.00, 'Pending',  '2023-08-18', 2);
INSERT IGNORE INTO Claim VALUES (3, '2023-10-05', 75000.00,  'Approved', '2023-10-01', 3);
INSERT IGNORE INTO Claim VALUES (4, '2024-01-12', 200000.00, 'Rejected', '2024-01-10', 6);
INSERT IGNORE INTO Claim VALUES (5, '2024-04-22', 90000.00,  'Approved', '2024-04-20', 9);
INSERT IGNORE INTO Claim VALUES (6, '2024-05-30', 30000.00,  'Pending',  '2024-05-28', 7);

-- Claim Settlement
INSERT IGNORE INTO Claim_Settlement VALUES (1, '2023-07-01', 42000.00, 'Paid', 'Settled after verification',   1);
INSERT IGNORE INTO Claim_Settlement VALUES (2, '2023-11-10', 70000.00, 'Paid', 'Partial approval post survey', 3);
INSERT IGNORE INTO Claim_Settlement VALUES (3, '2024-05-15', 88000.00, 'Paid', 'Full claim approved',          5);

SET FOREIGN_KEY_CHECKS = 1;

-- Verify all tables
SELECT * FROM Customer;
SELECT * FROM Insurance_Plan;
SELECT * FROM Policy;
SELECT * FROM Premium_Payment;
SELECT * FROM Claim;
SELECT * FROM Claim_Settlement;

SELECT c.Customer_ID, c.Name  Customer_Name,
    c.Phone, p.Policy_ID, p.Policy_Number, p.Status, p.Issue_Date
FROM Customer c
INNER JOIN Policy p ON c.Customer_ID = p.Customer_ID;

SELECT a.Agent_ID, a.Name  Agent_Name, a.Email, b.Branch_Name, c.Customer_ID,c.Name    Customer_Name
FROM Agent a
LEFT JOIN Branch b   ON a.Branch_ID = b.Branch_ID
LEFT JOIN Customer c ON a.Agent_ID  = c.Agent_ID;

SELECT p.Policy_ID, p.Policy_Number, p.Status, cl.Claim_ID, cl.Claim_Amount, cl.Claim_Status, 
cl.Claim_Date
FROM Claim cl
RIGHT JOIN Policy p ON cl.Policy_ID = p.Policy_ID;

SELECT cl.Claim_ID, cl.Claim_Amount, cl.Claim_Status, cl.Incident_Date,cs.Settlement_ID,
 cs.Settlement_Date, cs.Approved_Amount, cs.Payment_Status  Settlement_Payment_Status
FROM Claim cl
LEFT JOIN Claim_Settlement cs ON cl.Claim_ID = cs.Claim_ID
UNION
SELECT cl.Claim_ID,  cl.Claim_Amount, cl.Claim_Status, cl.Incident_Date, cs.Settlement_ID,
cs.Settlement_Date, cs.Approved_Amount, cs.Payment_Status 
FROM Claim cl
RIGHT JOIN Claim_Settlement cs ON cl.Claim_ID = cs.Claim_ID;

SELECT pp.Payment_ID, pp.Amount, pp.Payment_Mode, pp.Payment_Status, p.Policy_Number
FROM Premium_Payment pp
JOIN Policy p ON pp.Policy_ID = p.Policy_ID
WHERE pp.Amount > (
    SELECT AVG(Amount)
    FROM Premium_Payment
);

SELECT Customer_ID, Name, Phone, Email
FROM Customer
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Policy
    WHERE Policy_ID IN (
        SELECT Policy_ID
        FROM Claim
    )
);

SELECT Policy_ID, Policy_Number, Status,Issue_Date
FROM Policy
WHERE Policy_ID NOT IN (
    SELECT Policy_ID
    FROM Premium_Payment
    WHERE Payment_Status = 'Paid'
);

SELECT cl.Claim_ID, cl.Claim_Amount, cl.Claim_Status, cl.Claim_Date
FROM Claim cl
WHERE EXISTS (
    SELECT 1
    FROM Claim_Settlement cs
    WHERE cs.Claim_ID = cl.Claim_ID
);

SELECT c.Customer_ID, c.Name, c.Phone,
    (SELECT COUNT(*)
     FROM Policy p
     WHERE p.Customer_ID = c.Customer_ID) AS Total_Policies
FROM Customer c;