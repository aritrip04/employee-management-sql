# Employee Management System (MySQL)

A relational database project to manage employees, departments, jobs,
attendance, leave requests and salary history.

## Features
- Normalized schema (3NF) with PK, FK, UNIQUE, CHECK constraints
- Self-referencing foreign key for manager hierarchy
- 14+ queries: JOINs, subqueries, GROUP BY/HAVING, window functions, CTEs, recursive CTE
- View, stored procedures, function, trigger (salary audit), transaction handling

## ER Overview
departments 1—N employees N—1 jobs
employees 1—N attendance | leave_requests | salary_history
employees (manager_id) → employees (emp_id)

## How to Run
1. Install MySQL 8+
2. `git clone https://github.com/<your-username>/employee-management-sql.git`
3. `cd employee-management-sql`
4. `mysql -u root -p`
5. `source run_all.sql`
6. Run `sql/03_queries.sql` for sample analytics queries

## Tech
MySQL 8, VS Code, Git

## Screenshots

### Tables created
![Tables](docs/tables%20(2).png)

### Employee details view
![Employees](docs/employees%20(2).png)

### Analytical queries output
![Queries](docs/queries%20(2).png)

