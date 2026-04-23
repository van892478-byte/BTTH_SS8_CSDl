
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- 1. Department
CREATE TABLE Department (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- 2. Employee
CREATE TABLE Employee (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE,
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
    ON UPDATE CASCADE
);

-- 3. Project
CREATE TABLE Project (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT,
    start_date DATE DEFAULT (CURRENT_DATE),
    end_date DATE,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

-- Thêm cột email
ALTER TABLE Employee
ADD email VARCHAR(100) UNIQUE;

-- Sửa kiểu dữ liệu project_name
ALTER TABLE Project
MODIFY project_name VARCHAR(200);

-- Thêm CHECK constraint
ALTER TABLE Project
ADD CONSTRAINT chk_project_date
CHECK (end_date >= start_date);

-- Department
INSERT INTO Department (dept_id, dept_name, location) VALUES
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

-- Employee
INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) VALUES
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

-- Project
INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date) VALUES
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

-- Tăng lương phòng IT
UPDATE Employee
SET salary = salary + 200
WHERE dept_id = 1;

-- Cập nhật end_date NULL
UPDATE Project
SET end_date = '2024-12-31'
WHERE end_date IS NULL;

-- Xóa dự án trước 01-02-2024
DELETE FROM Project
WHERE start_date < '2024-02-01';

-- 1. CASE
SELECT 
    emp_name,
    email,
    CASE 
        WHEN gender = 1 THEN 'Nam'
        ELSE 'Nữ'
    END AS gender_name
FROM Employee;

-- 3. INNER JOIN
SELECT 
    e.emp_name,
    e.salary,
    d.dept_name
FROM Employee e
INNER JOIN Department d
ON e.dept_id = d.dept_id;

-- 4. ORDER BY + LIMIT
SELECT *
FROM Employee
ORDER BY salary DESC
LIMIT 2;

-- 5. GROUP BY + HAVING
SELECT 
    dept_id,
    COUNT(*) AS total_employee
FROM Employee
GROUP BY dept_id
HAVING COUNT(*) >= 2;

-- 6. Scalar Subquery
SELECT *
FROM Employee
WHERE salary > (
    SELECT AVG(salary) FROM Employee
);

-- 7. IN Subquery
SELECT *
FROM Employee
WHERE emp_id IN (
    SELECT emp_id FROM Project
);

