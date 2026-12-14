USE employee_db;

-- VIEW
CREATE OR REPLACE VIEW vw_employee_details AS
SELECT e.emp_id, CONCAT(e.first_name,' ',e.last_name) AS full_name,
       e.email, d.dept_name, j.job_title, e.salary, e.status
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN jobs j        ON e.job_id  = j.job_id;

-- TRIGGER: log every salary change
DROP TRIGGER IF EXISTS trg_salary_audit;
DELIMITER //
CREATE TRIGGER trg_salary_audit
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_history (emp_id, old_salary, new_salary)
        VALUES (OLD.emp_id, OLD.salary, NEW.salary);
    END IF;
END //
DELIMITER ;

-- STORED PROCEDURE: give a % raise
DROP PROCEDURE IF EXISTS sp_give_raise;
DELIMITER //
CREATE PROCEDURE sp_give_raise(IN p_emp_id INT, IN p_percent DECIMAL(5,2))
BEGIN
    IF p_percent <= 0 OR p_percent > 50 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Raise must be between 0 and 50 percent';
    END IF;
    UPDATE employees
    SET salary = ROUND(salary * (1 + p_percent/100), 2)
    WHERE emp_id = p_emp_id;
END //
DELIMITER ;

-- STORED PROCEDURE: add employee with transaction
DROP PROCEDURE IF EXISTS sp_add_employee;
DELIMITER //
CREATE PROCEDURE sp_add_employee(
    IN p_first VARCHAR(50), IN p_last VARCHAR(50), IN p_email VARCHAR(100),
    IN p_salary DECIMAL(10,2), IN p_job INT, IN p_dept INT, IN p_manager INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Insert failed, rolled back' AS message;
    END;
    START TRANSACTION;
    INSERT INTO employees (first_name,last_name,email,hire_date,salary,job_id,dept_id,manager_id)
    VALUES (p_first,p_last,p_email,CURDATE(),p_salary,p_job,p_dept,p_manager);
    COMMIT;
    SELECT 'Employee added successfully' AS message;
END //
DELIMITER ;

-- FUNCTION: annual salary
DROP FUNCTION IF EXISTS fn_annual_salary;
DELIMITER //
CREATE FUNCTION fn_annual_salary(p_emp_id INT) RETURNS DECIMAL(12,2)
DETERMINISTIC READS SQL DATA
BEGIN
    DECLARE v_sal DECIMAL(12,2);
    SELECT salary * 12 INTO v_sal FROM employees WHERE emp_id = p_emp_id;
    RETURN v_sal;
END //
DELIMITER ;