
-- Synthetic data for testing duplicates, ties and employees without sales.
CREATE TABLE department (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(60) NOT NULL UNIQUE
);
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES department(department_id),
    salary DECIMAL(10,2) NOT NULL
);
CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES employee(emp_id),
    sale_amount DECIMAL(10,2) NOT NULL
);

INSERT INTO department VALUES (10, 'Sales'), (20, 'Engineering'), (30, 'Operations');
INSERT INTO employee VALUES
    (1, 'Asha', 10, 65000), (2, 'Abhishek', 10, 59000),
    (3, 'Shubham', 20, 70000), (4, 'Meera', 20, 81000),
    (5, 'Asha', 30, 55000), (6, 'Kabir', 30, 52000);
INSERT INTO sales VALUES
    (101, 1, 9000), (102, 2, 3000), (103, 1, 7000),
    (104, 4, 9000), (105, 4, 7000), (106, 5, 1000);
