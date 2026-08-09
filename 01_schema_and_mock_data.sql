-- ==============================================================================
-- HR Analytics Database Schema and Mock Data
-- ==============================================================================

-- Create Tables
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    hire_date DATE,
    department_id INT,
    job_title VARCHAR(100),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE salaries (
    employee_id INT,
    salary DECIMAL(10, 2),
    effective_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_date DATE,
    performance_score INT CHECK (performance_score >= 1 AND performance_score <= 5),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE attrition (
    employee_id INT,
    exit_date DATE,
    reason VARCHAR(255),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Insert Mock Data
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Engineering'),
(2, 'Sales'),
(3, 'Human Resources'),
(4, 'Marketing');

INSERT INTO employees (employee_id, first_name, last_name, gender, hire_date, department_id, job_title) VALUES
(101, 'John', 'Doe', 'Male', '2019-03-15', 1, 'Software Engineer'),
(102, 'Jane', 'Smith', 'Female', '2020-01-10', 2, 'Sales Manager'),
(103, 'Robert', 'Brown', 'Male', '2018-11-05', 1, 'Senior Engineer'),
(104, 'Emily', 'Davis', 'Female', '2021-06-20', 3, 'HR Specialist'),
(105, 'Michael', 'Wilson', 'Male', '2022-02-14', 4, 'Marketing Analyst'),
(106, 'Sarah', 'Miller', 'Female', '2019-08-01', 1, 'Software Engineer'),
(107, 'David', 'Taylor', 'Male', '2020-10-15', 2, 'Sales Representative'),
(108, 'Laura', 'Anderson', 'Female', '2017-05-22', 1, 'Engineering Director');

INSERT INTO salaries (employee_id, salary, effective_date) VALUES
(101, 85000.00, '2023-01-01'),
(102, 95000.00, '2023-01-01'),
(103, 115000.00, '2023-01-01'),
(104, 65000.00, '2023-01-01'),
(105, 70000.00, '2023-01-01'),
(106, 88000.00, '2023-01-01'),
(107, 60000.00, '2023-01-01'),
(108, 150000.00, '2023-01-01');

INSERT INTO performance_reviews (review_id, employee_id, review_date, performance_score) VALUES
(1, 101, '2023-12-15', 4),
(2, 102, '2023-12-16', 5),
(3, 103, '2023-12-10', 4),
(4, 104, '2023-12-12', 3),
(5, 105, '2023-12-15', 4),
(6, 106, '2023-12-18', 3),
(7, 107, '2023-12-20', 2),
(8, 108, '2023-12-05', 5);

INSERT INTO attrition (employee_id, exit_date, reason) VALUES
(107, '2024-01-15', 'Low Performance'),
(104, '2024-03-01', 'Career Change');
