CREATE TABLE employees (
    id         INTEGER PRIMARY KEY,
    name       TEXT,
    dept       TEXT,
    title      TEXT,
    hire_date  TEXT,
    email      TEXT,
    phone      TEXT,
    salary     REAL,
    bonus      REAL,
    rating     TEXT
);
 
INSERT INTO employees VALUES
    (1,  'Harsh Sharma',    'Engineering', 'CEO',                  '2018-03-15', 'harsh@company.com',   '9876543210', 250000, 50000, 'Excellent'),
    (2,  'Ankit Verma',     'Engineering', 'Senior Developer',     '2019-06-01', 'ankit@company.com',   '9812345678', 120000, 15000, 'Excellent'),
    (3,  'Priya Nair',      'Engineering', 'Junior Developer',     '2020-01-10', 'priya@company.com',   '9823456789',  70000,  7000, 'Good'),
    (4,  'Sneha Gupta',     'HR',          'HR Manager',           '2019-08-20', 'sneha@company.com',   '9834567890', 110000, 12000, 'Excellent'),
    (5,  'Rahul Singh',     'HR',          'HR Executive',         '2021-03-05', 'rahul@company.com',   '9845678901',  65000,  5000, 'Good'),
    (6,  'Meera Joshi',     'Marketing',   'Marketing Head',       '2018-11-15', 'meera@company.com',   '9856789012', 115000, 13000, 'Good'),
    (7,  'Karan Patel',     'Marketing',   'Marketing Executive',  '2022-07-01', 'karan@company.com',   '9867890123',  60000,  4500, 'Average'),
    (8,  'Vikram Malhotra', 'Finance',     'CFO',                  '2017-05-20', 'vikram@company.com',  '9878901234', 200000, 40000, 'Excellent'),
    (9,  'Divya Reddy',     'Finance',     'Finance Analyst',      '2021-09-12', 'divya@company.com',   '9889012345',  80000,  8000, 'Good'),
    (10, 'Rohan Kapoor',    'Sales',       'Sales Manager',        '2020-04-18', 'rohan@company.com',   '9890123456', 105000, 11000, 'Excellent'),
    (11, 'Neha Bose',       'Sales',       'Sales Executive',      '2023-01-08', 'neha@company.com',    '9801234567',  55000,  4000, 'Good'),
    (12, 'Arjun Desai',     'Engineering', 'Full Stack Developer', '2022-11-25', 'arjun@company.com',   '9811234567',  75000,  7500, 'Good');
 
-- All employee details
SELECT * FROM employees;
 
-- Salary breakdown
SELECT name, title, salary, bonus, (salary + bonus) AS total_pay FROM employees ORDER BY total_pay DESC;
 
-- Department summary
SELECT dept, COUNT(*) AS headcount, AVG(salary) AS avg_salary, SUM(salary + bonus) AS payroll FROM employees GROUP BY dept;
 
-- Top performers
SELECT name, dept, title, rating FROM employees WHERE rating = 'Excellent';
 
-- Top 5 earners
SELECT name, title, (salary + bonus) AS total_pay FROM employees ORDER BY total_pay DESC LIMIT 5;
 