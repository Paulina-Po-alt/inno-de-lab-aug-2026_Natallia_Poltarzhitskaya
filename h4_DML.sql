--Вставить двух новых сотрудников в таблицу Employees (с любыми отделами, кроме 'IT').
INSERT INTO public.employees
    (firstname, lastname, department, salary)
VALUES
    ('John', 'Taylor', 'Marketing', 65000.00),
    ('Maria', 'Wilson', 'HR', 59000.00);

--Выбрать всех сотрудников из таблицы Employees.
select *
from public.employees

--Выбрать только FirstName и LastName сотрудников из отдела 'IT'.
select FirstName, LastName
from employees
where department = 'IT'

INSERT INTO Employees (FirstName, LastName, Department, Salary) VALUES
('Alice', 'Smith', 'HR', 60000.00),
('Bob', 'Johnson', 'IT', 75000.00),
('Charlie', 'Brown', 'Finance', 62000.00),
('Diana', 'Prince', 'IT', 80000.00),
('Eve', 'Davis', 'HR', 58000.00);
INSERT INTO Projects (ProjectName, Budget, StartDate, EndDate) VALUES
('Website Redesign', 150000.00, '2023-01-15', '2023-06-30'),
('Mobile App Development', 200000.00, '2023-03-01', '2023-10-31'),
('Internal Tools Upgrade', 80000.00, '2023-05-10', '2023-09-15');
INSERT INTO EmployeeProjects (EmployeeID, ProjectID, HoursWorked) VALUES
(2, 1, 160), -- Bob Johnson (ID 2) on Website Redesign (ID 1)
(4, 1, 120), -- Diana Prince (ID 4) on Website Redesign (ID 1)
(2, 2, 200), -- Bob Johnson (ID 2) on Mobile App Development (ID 2)
(1, 3, 80), -- Alice Smith (ID 1) on Internal Tools Upgrade (ID 3)
(3, 3, 100); -- Charlie Brown (ID 3) on Internal Tools Upgrade (ID 3)

--Выбрать только FirstName и LastName сотрудников из отдела 'IT'.
select FirstName, LastName
from employees
where department = 'IT'

--Обновить Salary 'Alice Smith' до 65000.00.
update employees
set salary = 65000
WHERE FirstName = 'Alice'
  AND LastName = 'Smith'
  
--Удалить сотрудника 'Eve Davis'.
  delete from employees 
  where FirstName = 'Eve'
  and LastName = 'Davis'
  
--Проверить все изменения, используя SELECT * FROM Employees;
  SELECT * FROM Employees