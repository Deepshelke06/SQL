CREATE DATABASE Practice;

USE Practice;

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(100),
    Emp_Email VARCHAR(100),
    Emp_Phone VARCHAR(15),
    Designation VARCHAR(100),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
);

INSERT INTO Department (Dept_ID, Dept_Name)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Sales'),
(6, 'Operations'),
(7, 'Customer Support'),
(8, 'Research'),
(9, 'Administration'),
(10, 'Business Development');

INSERT INTO Employee
(Emp_ID, Emp_Name, Emp_Email, Emp_Phone, Designation, Dept_ID)
VALUES
(101, 'Rahul', 'rahul@gmail.com', '9876543210', 'Developer', 1),
(102, 'Priya', 'priya@gmail.com', '9876543211', 'HR Executive', 2),
(103, 'Amit', 'amit@gmail.com', '9876543212', 'Accountant', 3),
(104, 'Sneha', 'sneha@gmail.com', '9876543213', 'Marketing Manager', 4),
(105, 'Rohit', 'rohit@gmail.com', '9876543214', 'Sales Executive', 5),
(106, 'Neha', 'neha@gmail.com', '9876543215', 'Operations Manager', 6),
(107, 'Karan', 'karan@gmail.com', '9876543216', 'Support Executive', 7),
(108, 'Pooja', 'pooja@gmail.com', '9876543217', 'Research Analyst', 8),
(109, 'Vikas', 'vikas@gmail.com', '9876543218', 'Administrator', 9),
(110, 'Anjali', 'anjali@gmail.com', '9876543219', 'Business Analyst', 10);
#employees 10 insert ,id, name,email,phone number, designation, depat_name, dept_id
#department 10 insert dept id,dept_name

SELECT * FROM Department;

SELECT * FROM Employee;

CREATE TABLE customer;



