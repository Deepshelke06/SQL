CREATE DATABASE Practice;

USE Practice;

CREATE TABLE department(
	dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE Employee(
	emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    phone_number BIGINT,
    designation VARCHAR(100),
    dept_id INT,
    
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
    );

ALTER TABLE Employee
ADD email VARCHAR(100);

INSERT INTO department (dept_id, dept_name)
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

INSERT INTO Employee (emp_id, emp_name, email, phone_number, designation, dept_id) VALUES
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

SELECT * FROM Employee;

SELECT * FROM Department;


