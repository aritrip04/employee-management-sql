DROP DATABASE IF EXISTS employee_db;
CREATE DATABASE employee_db;
USE employee_db;

CREATE TABLE departments (
    dept_id     INT AUTO_INCREMENT PRIMARY KEY,
    dept_name   VARCHAR(50) NOT NULL UNIQUE,
    location    VARCHAR(50)
);

CREATE TABLE jobs (
    job_id      INT AUTO_INCREMENT PRIMARY KEY,
    job_title   VARCHAR(50) NOT NULL,
    min_salary  DECIMAL(10,2) NOT NULL,
    max_salary  DECIMAL(10,2) NOT NULL,
    CHECK (max_salary >= min_salary)
);

CREATE TABLE employees (
    emp_id      INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    phone       VARCHAR(15),
    hire_date   DATE NOT NULL,
    salary      DECIMAL(10,2) NOT NULL CHECK (salary > 0),
    job_id      INT NOT NULL,
    dept_id     INT NOT NULL,
    manager_id  INT NULL,
    status      ENUM('Active','Resigned','On Leave') DEFAULT 'Active',
    FOREIGN KEY (job_id)     REFERENCES jobs(job_id),
    FOREIGN KEY (dept_id)    REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id) ON DELETE SET NULL
);

CREATE TABLE attendance (
    att_id      INT AUTO_INCREMENT PRIMARY KEY,
    emp_id      INT NOT NULL,
    att_date    DATE NOT NULL,
    status      ENUM('Present','Absent','Half Day') NOT NULL,
    UNIQUE (emp_id, att_date),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);

CREATE TABLE leave_requests (
    leave_id    INT AUTO_INCREMENT PRIMARY KEY,
    emp_id      INT NOT NULL,
    start_date  DATE NOT NULL,
    end_date    DATE NOT NULL,
    reason      VARCHAR(200),
    status      ENUM('Pending','Approved','Rejected') DEFAULT 'Pending',
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);

CREATE TABLE salary_history (
    hist_id     INT AUTO_INCREMENT PRIMARY KEY,
    emp_id      INT NOT NULL,
    old_salary  DECIMAL(10,2),
    new_salary  DECIMAL(10,2),
    changed_on  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_emp_manager ON employees(manager_id);