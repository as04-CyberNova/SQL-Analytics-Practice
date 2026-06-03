CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100),
    Specialization VARCHAR(100)
);

CREATE TABLE HospitalRecords (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100) UNIQUE,
    Age INT,
    Diagnosis VARCHAR(100),
    DoctorID INT FOREIGN KEY REFERENCES Doctors(DoctorID)
);

INSERT INTO Doctors VALUES (101, 'Dr. Mehta', 'General');
INSERT INTO Doctors VALUES (102, 'Dr. Sharma', 'Orthopedics');
INSERT INTO Doctors VALUES (103, 'Dr. Kapoor', 'Neurology');

INSERT INTO HospitalRecords VALUES (1, 'Aman Yadav', 25, 'Stomach Ache', 101);
INSERT INTO HospitalRecords VALUES (2, 'Abhyudaya Sinha', 19, 'Head Ache', 102);
INSERT INTO HospitalRecords VALUES (3, 'Akshat Gupta', 24, 'Bruished Hand', 101);
INSERT INTO HospitalRecords VALUES (4, 'Anjali', 23, 'Bruished Head', 103);
INSERT INTO HospitalRecords VALUES (5, 'Abhinav Gupta', 24, 'Bruished Leg', 102);

SELECT * FROM HospitalRecords;
SELECT COUNT(*) AS TotalPatients FROM HospitalRecords;
SELECT AVG(Age) AS AverageAge FROM HospitalRecords;
SELECT Diagnosis, COUNT(*) AS PatientCount FROM HospitalRecords GROUP BY Diagnosis;
SELECT MAX(Age) AS OldestPatientAge FROM HospitalRecords;
SELECT MIN(Age) AS YoungestPatientAge FROM HospitalRecords;
SELECT SUM(Age) AS TotalPatientAge FROM HospitalRecords;
SELECT Diagnosis, COUNT(*) AS PatientCount FROM HospitalRecords GROUP BY Diagnosis HAVING COUNT(*) > 1;
SELECT DISTINCT Diagnosis FROM HospitalRecords;
SELECT PatientName, Age FROM HospitalRecords WHERE Age BETWEEN 20 AND 25 ORDER BY Age DESC;
SELECT TOP 3 PatientName AS Name, Diagnosis AS Illness FROM HospitalRecords;

SELECT * FROM HospitalRecords UNION SELECT * FROM HospitalRecords WHERE Age > 20;
SELECT * FROM HospitalRecords INTERSECT SELECT * FROM HospitalRecords WHERE Diagnosis = 'Head Ache';
SELECT * FROM HospitalRecords EXCEPT SELECT * FROM HospitalRecords WHERE Diagnosis = 'Bruished Leg';

SELECT h.PatientName, d.DoctorName
FROM HospitalRecords h INNER JOIN Doctors d ON h.DoctorID = d.DoctorID;

SELECT h.PatientName, d.DoctorName
FROM HospitalRecords h LEFT JOIN Doctors d ON h.DoctorID = d.DoctorID;

SELECT PatientName
FROM HospitalRecords
WHERE DoctorID IN (SELECT DoctorID FROM Doctors WHERE Specialization = 'General');