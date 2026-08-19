CREATE DATABASE InsuranceDB;
USE InsuranceDB;
CREATE TABLE Branch (
    Branch_ID INT PRIMARY KEY,
    Branch_Name VARCHAR(50) NOT NULL,
    Location VARCHAR(50) NOT NULL
);
CREATE TABLE Agent(
    Agent_ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    Email VARCHAR(50) UNIQUE,
    Branch_ID INT,
    
    FOREIGN KEY (Branch_ID)
    REFERENCES Branch(Branch_ID)
);
CREATE TABLE Customer(
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    DOB DATE,
    Address VARCHAR(100),
    Phone VARCHAR(15) UNIQUE,
    Email VARCHAR(50) UNIQUE,
    
    Agent_ID INT,
    
    FOREIGN KEY (Agent_ID)
    REFERENCES Agent(Agent_ID)
);
CREATE TABLE Insurance_Plan(
    Plan_ID INT PRIMARY KEY,
    Plan_Name VARCHAR(50) NOT NULL,
    
    Coverage_Amount DECIMAL(10,2)
    CHECK(Coverage_Amount > 0),
    
    Base_Premium DECIMAL(10,2)
    CHECK(Base_Premium > 0)
);
CREATE TABLE Policy(
    Policy_ID INT PRIMARY KEY,
    
    Policy_Number VARCHAR(30)
    UNIQUE NOT NULL,
    
    Issue_Date DATE,
    
    Status VARCHAR(20)
    DEFAULT 'Active',
    
    Customer_ID INT,
    Plan_ID INT,
    
    FOREIGN KEY(Customer_ID)
    REFERENCES Customer(Customer_ID),
    
    FOREIGN KEY(Plan_ID)
    REFERENCES Insurance_Plan(Plan_ID)
);
CREATE TABLE Premium_Payment(
    Payment_ID INT PRIMARY KEY,
    
    Amount DECIMAL(10,2)
    CHECK(Amount > 0),
    
    Payment_Date DATE,
    
    Payment_Status VARCHAR(20)
    DEFAULT 'Pending',
    
    Policy_ID INT,
    
    FOREIGN KEY(Policy_ID)
    REFERENCES Policy(Policy_ID)
);
CREATE TABLE Claim(
    Claim_ID INT PRIMARY KEY,
    
    Claim_Date DATE,
    
    Claim_Amount DECIMAL(10,2)
    CHECK(Claim_Amount > 0),
    
    Claim_Status VARCHAR(20)
    DEFAULT 'Pending',
    
    Policy_ID INT,
    
    FOREIGN KEY(Policy_ID)
    REFERENCES Policy(Policy_ID)
);
INSERT INTO Branch
VALUES(1,'Ludhiana','Punjab');

INSERT INTO Branch
VALUES(1,'Delhi','Delhi');
SELECT * FROM Branch;
INSERT INTO Branch
VALUES(1,'Ludhiana','Punjab');
INSERT INTO Branch
VALUES(2,NULL,'Punjab');
INSERT INTO Agent
VALUES(
101,
'Rahul',
'9999999999',
'[email protected]',
1
);
INSERT INTO Agent
VALUES(
102,
'Aman',
'9999999999',
'[email protected]',
1
);
INSERT INTO Insurance_Plan
VALUES
1,
'Gold Plan',
-50000,
1000
);
INSERT INTO Customer
VALUES(
1,
'Nehal',
'2004-01-01',
'Bangalore',
'8888888888',
'[email protected]',
999
);
ALTER TABLE Customer	

ADD CONSTRAINT chk_phone

CHECK(
LENGTH(Phone)=10
);
ALTER TABLE Customer

ADD CONSTRAINT unique_email

UNIQUE(Email);
SHOW CREATE TABLE Customer;
SHOW CREATE TABLE Customer;
ALTER TABLE Customer

DROP INDEX unique_email;
SHOW CREATE TABLE Customer;
INSERT INTO Branch
VALUES(
1,
'Ludhiana Branch',
'Punjab'
);
INSERT INTO Agent
VALUES(
101,
'Rahul',
'9999999999',
'[email protected]',
1
);
DELETE FROM Branch
WHERE Branch_ID=1;
ALTER TABLE Agent

DROP FOREIGN KEY agent_ibfk_1;
ALTER TABLE Agent

ADD CONSTRAINT fk_branch

FOREIGN KEY(Branch_ID)

REFERENCES Branch(Branch_ID)

ON DELETE CASCADE;
DELETE FROM Branch
WHERE Branch_ID=1;
INSERT INTO Branch
VALUES(
10,
'Delhi Branch',
'Delhi'
);

SELECT * FROM Branch;

TRUNCATE TABLE Branch;
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Branch;
SET FOREIGN_KEY_CHECKS = 1;
SELECT * FROM Branch;

DROP TABLE Branch;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE Branch;
SELECT * FROM Branch;
