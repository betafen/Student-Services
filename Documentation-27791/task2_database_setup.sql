-- TASK 2: DATABASE SETUP (SQL Scripts)
-- Student Services Management System
-- PC Kinyanjui Technical Training Institute
-- Step 1: Creating the project database
CREATE DATABASE student_services;

-- Step 2: I switched to the new database so all following
-- commands apply to it by default
USE student_services;

-- Step 3: Creating user accounts with different permission levels

-- Administrator account: full control over everything
CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'Admin@1234';
GRANT ALL PRIVILEGES ON student_services.* TO 'admin_user'@'localhost';

-- Staff (lecturers) account: can read, insert, and update data,
-- but cannot delete records or change table structure
CREATE USER 'faculty_user'@'localhost' IDENTIFIED BY 'Faculty@1234';
GRANT SELECT, INSERT, UPDATE ON student_services.* TO 'faculty_user'@'localhost';

-- Student account: read-only access (e.g. viewing their own results)
CREATE USER 'student_user'@'localhost' IDENTIFIED BY 'Student@1234';
GRANT SELECT ON student_services.* TO 'student_user'@'localhost';

-- Applying all the above permission changes immediately
FLUSH PRIVILEGES;

-- Step 4: Creating the Departments table
-- Includes a PRIMARY KEY (department_id) and NOT NULL constraints
-- on every column.

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(50) NOT NULL,
    head_of_dept VARCHAR(100) NOT NULL
);


-- Step 5: Insert at least 5 sample department records.

INSERT INTO Departments (name, location, head_of_dept) VALUES
('Computer Science', 'Block A', 'Mr. Kamau'),
('Business Studies', 'Block B', 'Ms. Wanjiku'),
('Electrical Engineering', 'Block C', 'Mr. Otieno'),
('Civil Engineering', 'Block D', 'Ms. Achieng'),
('Fashion and Design', 'Block E', 'Mrs. Njeri');

-- Step 6: Verifying the data was inserted correctly.

SELECT * FROM Departments;
...
