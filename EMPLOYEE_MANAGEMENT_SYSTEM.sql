-- Employe Manage ment SQL project

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Jobs (
    job_id INT PRIMARY KEY,
    job_title VARCHAR(50),
    min_salary INT,
    max_salary INT
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE,
    job_id INT,
    salary INT,
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (job_id) REFERENCES Jobs(job_id),
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Employees(emp_id)
);

CREATE TABLE Salaries (
    salary_id INT PRIMARY KEY,
    emp_id INT,
    salary INT,
    effective_from DATE,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

CREATE TABLE Attendance (
    att_id INT PRIMARY KEY,
    emp_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE
);

CREATE TABLE Employee_Project (
    emp_id INT,
    project_id INT,
    role VARCHAR(50),
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Departments VALUES
(1,'HR'),(2,'Finance'),(3,'IT'),(4,'Sales');

INSERT INTO Jobs VALUES
(1,'HR Executive',25000,40000),
(2,'Software Engineer',30000,80000),
(3,'Manager',60000,120000),
(4,'Sales Executive',20000,45000);

INSERT INTO Employees VALUES
(101,'Ravi','Kumar','ravi@abc.com','9991112222','2020-05-12',2,55000,3,NULL),
(102,'Sita','Devi','sita@abc.com','9991238888','2021-07-10',1,30000,1,101),
(103,'Arjun','Reddy','arjun@abc.com','8885554444','2019-01-20',3,90000,3,NULL),
(104,'Rahul','Sharma','rahul@abc.com','7772223333','2018-03-22',4,25000,4,103),
(105,'Priya','Singh','priya@abc.com','6664441111','2022-02-15',2,60000,3,103);


SELECT * FROM DEPARTMENTS;

SELECT * FROM JOBS;

SELECT * FROM EMPLOYEES;

-- Display all records from Employees.

SELECT * FROM EMPLOYEES;

-- Show first_name and salary of all employees.

SELECT FIRST_NAME,SALARY FROM EMPLOYEES;

-- Display employees hired after 2020.

SELECT EMP_ID, FIRST_NAME,LAST_NAME, HIRE_DATE FROM EMPLOYEES WHERE year(HIRE_DATE) > 2020;

-- List employees whose salary > 40,000.

SELECT SALARY FROM EMPLOYEES WHERE SALARY > 40000;

-- Show unique department IDs.
SELECT DISTINCT DEPT_ID FROM departments;
-- Count total employees.
SELECT COUNT(*) FROM EMPLOYEES;
-- Find max salary.
SELECT MAX(SALARY) FROM employees;
-- Find min salary.
SELECT MIN(SALARY) FROM EMPLOYEES;
-- Find average salary.
SELECT AVG(SALARY) FROM EMPLOYEES;
-- Find employees whose name starts with 'R'.
SELECT LAST_NAME FROM EMPLOYEES WHERE LAST_NAME LIKE 'R%';











-- List employees with department names.

SELECT D.*, E.*
FROM DEPARTMENTS AS D RIGHT JOIN EMPLOYEES AS E
ON D.DEPT_ID = E.DEPT_ID;

-- Show employees with their job titles.

SELECT J.JOB_ID, J.JOB_TITLE, E.*
FROM JOBS AS J LEFT JOIN EMPLOYEES AS E
ON J.JOB_ID = E.JOB_ID;

/* Employees and manager names (self join).

Display department and number of employees.

List employees working in IT department.

Show job-wise highest salary.

List employees who are managers.

List employees and projects they work on.

List employees who are not assigned to any project.

Show employee count in each department.

*/

SELECT SALARY FROM EMPLOYEESeffective_from
ORDER BY SALARY DESC LIMIT 1 OFFSET 1;

SELECT MAX(SALARY) FROM employees
WHERE SALARY < (SELECT MAX(SALARY)
FROM EMPLOYEES);

select * from salaries;

select * from idx_salaries_emp_id;