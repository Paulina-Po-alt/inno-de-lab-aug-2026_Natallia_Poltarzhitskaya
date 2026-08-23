--Задание 6: DML (Optional)
--Цель: Объединение DML-операций с JOIN, подзапросами и условной логикой.
--Действия:
--1. Найти ProjectName всех проектов, в которых 'Bob Johnson' работал более 150 часов.

select p.projectname
from employees e 
join employeeprojects ep
	on e.employeeid = ep.employeeid
join projects p
	on ep.projectid = p.projectid
where e.firstname = 'Bob'
and e.lastname = 'Johnson'
and ep.hoursworked > 150

--2. Увеличить Budget всех проектов на 10%, если к ним назначен хотя бы один сотрудник из отдела 'IT'.
--EXISTS проверяет: есть ли хотя бы один сотрудник из отдела IT, назначенный на данный проект.Если есть → Budget увеличивается на 10%.
update projects p 
set Budget = Budget * 1.10
where exists (      
	select 1
	from employeeprojects ep
	join employees e 
		on ep.employeeid = e.employeeid
	join departments d 
		on e.department = d.departmentname 
	where ep.projectid = p.projectid 
	and d.departmentname = 'IT')

--3. Для любого проекта, у которого еще нет EndDate (EndDate IS NULL), установить EndDate на один год позже его StartDate.
update projects p 
set enddate = p.startdate + interval '1 year'
where enddate is null

--4. Вставить нового сотрудника и немедленно назначить его на проект 'Website Redesign' с 80 отработанными часами, все в рамках одной транзакции. Использовать предложение RETURNING, чтобы получить EmployeeID вновь вставленного сотрудника.
begin;
with new_employee as (
	insert into employees (FirstName, LastName, Department)
    values ('John', 'Smith', 'hr')
    returning EmployeeID
)
insert into Employeeprojects (EmployeeID, ProjectID, HoursWorked)
select 
    new_employee.EmployeeID,
    p.ProjectID,
    80
from new_employee
join Projects p on p.ProjectName = 'Website Redesign';

commit;

rollback 
