CREATE TABLE Dept02 (
    deptId INT PRIMARY KEY,
    deptName VARCHAR(40)
);

CREATE TABLE Emp02 (
    empId INT PRIMARY KEY,
    empName VARCHAR(40),
    deptId INT,
    FOREIGN KEY (deptId) REFERENCES Dept02(deptId)
);

INSERT INTO Dept02 VALUES 
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Manager');


INSERT INTO Dept02 VALUES 
(null, 'MR');
INSERT INTO Emp02 VALUES 
(101, 'Abhay', 1),
(102, 'Aakash', 2),
(103, 'Aman', 3),
(104, 'Anurag', 4),
(105, 'Amit', 5);

INSERT INTO Emp02 VALUES 
(106, 'Abhay', null)


SELECT * FROM Dept02;
SELECT * FROM Emp02;

SELECT e.empId, e.empName, d.deptName 
FROM Emp02 e 
INNER JOIN Dept02 d ON e.deptId = d.deptId;

SELECT e.empId, e.empName, d.deptName 
FROM Emp02 e 
LEFT JOIN Dept02 d ON e.deptId = d.deptId;

SELECT e.empId, e.empName, d.deptName 
FROM Emp02 e 
RIGHT JOIN Dept02 d ON e.deptId = d.deptId;

SELECT e.empId, e.empName, d.deptName 
FROM Emp02 e 
FULL OUTER JOIN Dept02 d ON e.deptId = d.deptId;