--Увеличить Salary всех сотрудников в отделе 'HR' на 10%.
update employees
set Salary = Salary * 1.10
where department = 'HR'

--Обновить Department любого сотрудника с Salary выше 70000.00 на 'Senior IT'.
update employees
set department = 'Senior IT'
where salary > 70000

--Удалить всех сотрудников, которые не назначены ни на один проект в таблице EmployeeProjects. Подсказка: Используйте подзапрос NOT EXISTS или LEFT JOIN
delete from Employees e  --удаляем сотрудников из Employees
where NOT exists (
	select 1 from employeeprojects e2
	where e2.employeeid = e.employeeid
)

select *
from employeeprojects e  
 
--В рамках одной транзакции, вставить новый проект и назначить на него двух существующих сотрудников с определенным количеством HoursWorked в EmployeeProjects.
begin;
	insert into Projects (projectname, budget, startdate, enddate)
	values ('Database Migration', 170000, '2023-11-30', '2024-05-30')
	returning ProjectID;
	
	insert into employeeprojects (EmployeeID, ProjectID, HoursWorked)
	values (2, 4, 160);
	
	insert into employeeprojects (EmployeeID, ProjectID, HoursWorked)
	values (4, 4, 120);
commit

BEGIN;

INSERT INTO EmployeeProjects (EmployeeID, ProjectID, HoursWorked)
VALUES (2, 5, 160);

INSERT INTO EmployeeProjects (EmployeeID, ProjectID, HoursWorked)
VALUES (4, 5, 120);

COMMIT;



