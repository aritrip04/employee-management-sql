USE employee_db;

-- 1. All active employees with department and job (JOIN)
SELECT e.emp_id, CONCAT(e.first_name,' ',e.last_name) AS full_name,
       d.dept_name, j.job_title, e.salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN jobs j        ON e.job_id  = j.job_id
WHERE e.status = 'Active';

-- 2. Department-wise headcount and average salary (GROUP BY / HAVING)
SELECT d.dept_name, COUNT(*) AS headcount, ROUND(AVG(e.salary),2) AS avg_salary
FROM employees e JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING COUNT(*) >= 2
ORDER BY avg_salary DESC;

-- 3. Employees earning more than the company average (SUBQUERY)
SELECT first_name, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 4. Highest-paid employee in each department (CORRELATED SUBQUERY)
SELECT e.first_name, e.last_name, e.dept_id, e.salary
FROM employees e
WHERE e.salary = (SELECT MAX(salary) FROM employees WHERE dept_id = e.dept_id);

-- 5. Second highest salary
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 6. Employee and their manager (SELF JOIN)
SELECT CONCAT(e.first_name,' ',e.last_name) AS employee,
       CONCAT(m.first_name,' ',m.last_name) AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

-- 7. Salary rank within department (WINDOW FUNCTIONS)
SELECT first_name, dept_id, salary,
       RANK()       OVER (PARTITION BY dept_id ORDER BY salary DESC) AS dept_rank,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS overall_rank
FROM employees;

-- 8. Top 3 earners per department (CTE + window function)
WITH ranked AS (
    SELECT e.*, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn
    FROM employees e
)
SELECT first_name, last_name, dept_id, salary FROM ranked WHERE rn <= 3;

-- 9. Full reporting hierarchy (RECURSIVE CTE)
WITH RECURSIVE org AS (
    SELECT emp_id, first_name, manager_id, 1 AS level
    FROM employees WHERE manager_id IS NULL
    UNION ALL
    SELECT e.emp_id, e.first_name, e.manager_id, o.level + 1
    FROM employees e JOIN org o ON e.manager_id = o.emp_id
)
SELECT * FROM org ORDER BY level, emp_id;

-- 10. Employees with more than 5 years of service
SELECT first_name, last_name, hire_date,
       TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years_of_service
FROM employees
WHERE TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) > 5;

-- 11. Departments with no employees (LEFT JOIN + NULL check)
SELECT d.dept_name
FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

-- 12. Duplicate email check
SELECT email, COUNT(*) FROM employees GROUP BY email HAVING COUNT(*) > 1;

-- 13. Leave summary by status (CASE)
SELECT status, COUNT(*) AS total_requests FROM leave_requests GROUP BY status;

SELECT first_name, salary,
  CASE WHEN salary >= 100000 THEN 'High'
       WHEN salary >= 50000  THEN 'Medium'
       ELSE 'Low' END AS salary_band
FROM employees;

-- 14. Monthly attendance report
SELECT e.first_name, 
       SUM(a.status='Present')  AS present_days,
       SUM(a.status='Absent')   AS absent_days,
       SUM(a.status='Half Day') AS half_days
FROM employees e JOIN attendance a ON e.emp_id = a.emp_id
GROUP BY e.emp_id, e.first_name;