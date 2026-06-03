create database college;
use college;
CREATE TABLE Students (
StudentID INT,
FirstName VARCHAR(50),
LastName VARCHAR(50),
Age INT CHECK (Age BETWEEN 18 AND 30),
Email VARCHAR(100),
City VARCHAR(50),
Marks INT,
PRIMARY KEY (StudentID),
UNIQUE (Email)
);

INSERT INTO Students VALUES
(1, 'John', 'Doe', 20, 'john@example.com', 'New York', 85),
(2, 'Jane', 'Smith', 22, 'jane@example.com', 'London', 90),
(3, 'Mike', 'Brown', 25, 'mike@example.com', NULL, 70),
(4, 'Anna', 'Taylor', 19, 'anna@example.com', 'Paris', 95);

select * from Students;

UPDATE Students
SET Marks = 88
WHERE StudentID = 3;

DELETE FROM Students
WHERE Marks < 75;

ALTER TABLE Students
ADD Phone VARCHAR(15);

SELECT StudentID, CONCAT(FirstName, ' ', LastName) AS FullName, Marks + 5 AS BonusMarks
FROM Students;

SELECT FirstName, Marks
FROM Students
WHERE Marks >= 90;

SELECT * FROM Students
WHERE Age BETWEEN 20 AND 25;

SELECT * FROM Students
WHERE Age NOT BETWEEN 20 AND 25;

SELECT * FROM Students
WHERE City IN ('London', 'Paris');

SELECT * FROM Students
WHERE City NOT IN ('London', 'Paris');

SELECT * FROM Students
WHERE City IS NULL;

SELECT * FROM Students
WHERE City IS NOT NULL;

SELECT DISTINCT City FROM Students;

SELECT * FROM Students
WHERE FirstName LIKE 'J%';

SELECT TOP 2 * FROM Students
ORDER BY Marks DESC;

SELECT * FROM Students
ORDER BY Marks DESC
LIMIT 2;

TRUNCATE TABLE Students;