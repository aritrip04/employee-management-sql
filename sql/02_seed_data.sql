USE employee_db;

INSERT INTO departments (dept_name, location) VALUES
('Engineering','Kolkata'),('HR','Bengaluru'),('Finance','Chennai'),
('Sales','Mumbai'),('Support','Hyderabad');

INSERT INTO jobs (job_title, min_salary, max_salary) VALUES
('Software Engineer', 40000, 90000),
('Senior Engineer',   80000, 150000),
('HR Executive',      30000, 60000),
('Accountant',        35000, 70000),
('Sales Executive',   25000, 70000),
('Support Analyst',   22000, 50000);

INSERT INTO employees
(first_name,last_name,email,phone,hire_date,salary,job_id,dept_id,manager_id,status) VALUES
('Arjun','Sen','arjun.sen@corp.com','9000000001','2018-03-12',140000,2,1,NULL,'Active'),
('Priya','Das','priya.das@corp.com','9000000002','2019-07-01',95000,2,1,1,'Active'),
('Rahul','Ghosh','rahul.ghosh@corp.com','9000000003','2021-01-15',60000,1,1,2,'Active'),
('Sneha','Roy','sneha.roy@corp.com','9000000004','2022-06-20',55000,1,1,2,'Active'),
('Amit','Verma','amit.verma@corp.com','9000000005','2017-09-10',58000,3,2,NULL,'Active'),
('Neha','Gupta','neha.gupta@corp.com','9000000006','2020-02-25',40000,3,2,5,'Active'),
('Vikram','Singh','vikram.singh@corp.com','9000000007','2016-11-05',65000,4,3,NULL,'Active'),
('Anita','Nair','anita.nair@corp.com','9000000008','2021-08-30',45000,4,3,7,'On Leave'),
('Rohan','Mehta','rohan.mehta@corp.com','9000000009','2019-04-18',62000,5,4,NULL,'Active'),
('Kavya','Iyer','kavya.iyer@corp.com','9000000010','2023-01-09',32000,5,4,9,'Active'),
('Sourav','Dey','sourav.dey@corp.com','9000000011','2022-10-03',30000,6,5,NULL,'Active'),
('Pooja','Jain','pooja.jain@corp.com','9000000012','2020-12-14',28000,6,5,11,'Resigned');

INSERT INTO attendance (emp_id, att_date, status) VALUES
(1,'2026-12-01','Present'),(2,'2026-12-01','Present'),(3,'2026-12-01','Absent'),
(1,'2026-12-02','Present'),(2,'2026-12-02','Half Day'),(3,'2026-12-02','Present');

INSERT INTO leave_requests (emp_id,start_date,end_date,reason,status) VALUES
(8,'2026-12-10','2026-12-20','Medical','Approved'),
(3,'2026-12-24','2026-12-26','Vacation','Pending'),
(6,'2026-11-05','2026-11-06','Personal','Rejected');