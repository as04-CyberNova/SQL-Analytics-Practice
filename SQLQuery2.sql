CREATE TABLE Departments (
    DeptID INT NOT NULL,
    DeptName NVARCHAR(100),
    Location NVARCHAR(100),
    CONSTRAINT PK_Departments PRIMARY KEY (DeptID)
);

CREATE TABLE Employees (
    EmpID INT NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    EmpName NVARCHAR(100),
    Salary DECIMAL(10,2),
    DeptID INT,
    CONSTRAINT PK_Employees PRIMARY KEY (EmpID),
    CONSTRAINT UQ_Employees_Email UNIQUE (Email),
    CONSTRAINT FK_Employees_Departments FOREIGN KEY (DeptID)
        REFERENCES Departments(DeptID)
);

EXEC sp_rename 'Employees.EmpName', 'FullName', 'COLUMN';

INSERT INTO Departments (DeptID, DeptName, Location)
VALUES (201, 'HR', 'Delhi'),
       (202, 'IT', 'Mumbai');

INSERT INTO Employees (EmpID, Email, FullName, Salary, DeptID)
VALUES (1, 'alice@example.com', 'Alice Kumar', 50000, 201),
       (2, 'bob@example.com', 'Bob Singh', 60000, 202);

INSERT INTO Employees (EmpID, Email, FullName, Salary, DeptID)
VALUES (3, 'alice@example.com', 'Charlie Verma', 55000, 201);

Select*from Employees;
Select*from Departments;