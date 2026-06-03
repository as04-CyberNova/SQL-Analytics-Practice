CREATE TABLE Departments02 (
    dept_id INT PRIMARY KEY,
    dept_name NVARCHAR(100)
);

CREATE TABLE Employees02 (
    emp_id INT PRIMARY KEY,
    name NVARCHAR(100),
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id) REFERENCES Departments02(dept_id)
);

INSERT INTO Departments02 (dept_id, dept_name) VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

INSERT INTO Employees02 (emp_id, name, dept_id, salary) VALUES
(201, 'Anita', 1, 52000),
(202, 'Ravi', 1, 58000),
(203, 'Karan', 2, 75000),
(204, 'Meera', 2, 82000),
(205, 'Sonia', 2, 95000),
(206, 'Vikram', 3, 54000),
(207, 'Nisha', 3, 66000);

WITH DeptAvg AS (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM Employees02
    GROUP BY dept_id
)
SELECT e.name,
       e.salary,
       e.dept_id,
       CASE 
           WHEN e.salary > d.avg_salary THEN 'Above Average'
           WHEN e.salary = d.avg_salary THEN 'Exactly Average'
           ELSE 'Below Average'
       END AS SalaryStatus,
       CASE e.dept_id
           WHEN 1 THEN 'HR Department'
           WHEN 2 THEN 'IT Department'
           WHEN 3 THEN 'Finance Department'
           ELSE 'Other Department'
       END AS DepartmentName
FROM Employees02 AS e
JOIN DeptAvg AS d ON e.dept_id = d.dept_id;