-- ==============================================================================
-- HR Analytics SQL Queries
-- ==============================================================================

-- 1. Overall Attrition Rate
-- Calculates the percentage of employees who have left the company.
SELECT 
    COUNT(a.employee_id) AS total_attrition,
    (SELECT COUNT(*) FROM employees) AS total_employees,
    ROUND((COUNT(a.employee_id) * 100.0) / (SELECT COUNT(*) FROM employees), 2) AS attrition_rate_percentage
FROM attrition a;


-- 2. Department-wise Attrition Rate
-- Identifies which departments have the highest turnover.
SELECT 
    d.department_name,
    COUNT(e.employee_id) AS total_employees_in_dept,
    COUNT(a.employee_id) AS employees_left,
    ROUND((COUNT(a.employee_id) * 100.0) / COUNT(e.employee_id), 2) AS dept_attrition_rate
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
LEFT JOIN attrition a ON e.employee_id = a.employee_id
GROUP BY d.department_name
ORDER BY dept_attrition_rate DESC;


-- 3. Average Salary by Department
-- Finds the average salary for each department to identify salary gaps.
SELECT 
    d.department_name,
    ROUND(AVG(s.salary), 2) AS average_salary,
    MIN(s.salary) AS min_salary,
    MAX(s.salary) AS max_salary
FROM departments d
JOIN employees e ON d.department_id = e.department_id
JOIN salaries s ON e.employee_id = s.employee_id
GROUP BY d.department_name
ORDER BY average_salary DESC;


-- 4. Top Performers
-- Identifies employees with the highest performance scores.
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    pr.performance_score
FROM employees e
JOIN performance_reviews pr ON e.employee_id = pr.employee_id
JOIN departments d ON e.department_id = d.department_id
WHERE pr.performance_score = 5
ORDER BY d.department_name, e.last_name;


-- 5. Average Salary vs. Performance Score
-- Checks if there is a correlation between salary and performance.
SELECT 
    pr.performance_score,
    COUNT(e.employee_id) AS num_employees,
    ROUND(AVG(s.salary), 2) AS average_salary
FROM employees e
JOIN salaries s ON e.employee_id = s.employee_id
JOIN performance_reviews pr ON e.employee_id = pr.employee_id
GROUP BY pr.performance_score
ORDER BY pr.performance_score DESC;
