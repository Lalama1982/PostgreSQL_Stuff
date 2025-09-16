-- DROP TABLE employees;
-- DROP TABLE departments;
/
-- Create the parent table (departments)
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);
/
-- Insert data into the parent table
INSERT INTO departments (department_name) VALUES
('Sales'),
('Marketing'),
('Engineering');
/
SELECT * FROM departments;
/
-- Create the child table (employees) with a foreign key referencing departments
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department_id INT,
    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
);
/
-- Insert data into the child table, referencing existing department_ids
INSERT INTO employees (first_name, last_name, department_id) VALUES
('John', 'Doe', 1), -- References 'Sales'
('Jane', 'Smith', 2), -- References 'Marketing'
('Peter', 'Jones', 1), -- References 'Sales'
('Alice', 'Williams', 3); -- References 'Engineering'
/
SELECT * FROM employees;
/
INSERT INTO employees (first_name, last_name, department_id) VALUES
('Bob', 'Brown', NULL); -- An employee without an assigned department (if department_id is nullable)
/
INSERT INTO employees (first_name, last_name, department_id) VALUES
('Adam', 'Keith', 9); -- An employee with an undefined department