USE INSURANCEDB;

START TRANSACTION;

INSERT INTO Claim VALUES
(7, CURDATE(), 55000.00, 'Pending', '2024-09-10', 5);

UPDATE Policy
SET Status = 'Claim Filed'
WHERE Policy_ID = 5;

COMMIT;


START TRANSACTION;

INSERT INTO Claim VALUES
(8, CURDATE(), 80000.00, 'Pending', '2024-09-11', 999);
-- This will fail — Policy_ID 999 does not exist (FK violation)

UPDATE Policy
SET Status = 'Claim Filed'
WHERE Policy_ID = 999;

ROLLBACK;

INSERT INTO Claim VALUES
(9, CURDATE(), 40000.00, 'Pending', '2024-09-12', 3);

INSERT INTO Claim VALUES
(10, CURDATE(), 40000.00, 'Pending', '2024-09-12', 888);

INSERT INTO Claim VALUES
(11, CURDATE(), -5000.00, 'Pending', '2024-09-12', 3);

INSERT INTO Claim VALUES
(1, CURDATE(), 20000.00, 'Pending', '2024-09-12', 3);

START TRANSACTION;

UPDATE Claim
SET Claim_Status = 'Approved'
WHERE Claim_ID = 2;

SELECT Claim_ID, Claim_Status
FROM Claim
WHERE Claim_ID = 2;

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

START TRANSACTION;
SELECT Claim_ID, Claim_Status
FROM Claim
WHERE Claim_ID = 2;
COMMIT;

START TRANSACTION;

INSERT INTO Claim_Settlement VALUES
(4, CURDATE(), 52000.00, 'Paid', 'Claim approved after survey', 7);

COMMIT;



