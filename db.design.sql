CREATE TABLE Employee(
    Employee_id INT PRIMARY KEY,
    First_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE
)


CREATE TABLE TASK(
    task_id INT PRIMARY KEY,
    task_name VARCHAR(100),
    employee_id INT
)

DROP TABLE IF EXISTS Project;
CREATE TABLE Project(
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    assigned_to INT[]
)

INSERT INTO Employee (Employee_id, First_name, last_name, hire_date) VALUES
(1, 'John', 'Doe', '2020-01-15'),
(2, 'Jane', 'Smith', '2019-03-22'),
(3, 'Emily', 'Johnson', '2021-07-30');
INSERT INTO TASK (task_id, task_name, employee_id) VALUES
(101, 'fix lights', 1),
(102, 'create new program', 2),
(103, 'enjoy the day', 3);

INSERT INTO Project (project_id, project_name, start_date, end_date, assigned_to) VALUES
(201, 'Office Renovation', '2022-05-01', '2022-10-31', ARRAY[1]),
(202, 'Software Development', '2021-11-15', '2022-06-30', ARRAY[1, 2]),
(203, 'Marketing Campaign', '2022-02-01', '2022-08-31', ARRAY[1]);


SELECT
    task.task_id,
    task.task_name as task_name,
    employee.first_name as  employee_first_name,
    employee.last_name as employee_last_name
    
FROM task
JOIN    Employee  ON task.employee_id = employee.Employee_id;

select * from employee;

