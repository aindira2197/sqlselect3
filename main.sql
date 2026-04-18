CREATE TABLE departments (
    id INT,
    name VARCHAR(50)
);

CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    department_id INT,
    salary INT
);

INSERT INTO departments VALUES
(1,'IT'),(2,'HR');

INSERT INTO employees VALUES
(1,'Ali',1,4000),
(2,'Vali',1,3500),
(3,'Sami',2,3000);

SELECT d.name, AVG(e.salary) AS avg_salary
FROM departments d
INNER JOIN employees e ON d.id = e.department_id
GROUP BY d.name
HAVING AVG(e.salary) > 3500;
