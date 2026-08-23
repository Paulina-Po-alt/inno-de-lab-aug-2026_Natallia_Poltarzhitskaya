--Функция: Создать функцию PostgreSQL с именем CalculateAnnualBonus, которая принимает employee_id и Salary в качестве входных данных и возвращает рассчитанную сумму бонуса (10 % от Salary) для этого сотрудника. Используйте PL/pgSQL для тела функции.

--1. Создаем функцию с именем CalculateAnnualBonus
create or replace function CalculateAnnualBonus (
	employee_id INT,       -- первый входной параметр
	salary DECIMAL(10, 2)  -- второй входной параметр
)
-- функция возвращает денежное (числовое) значение
returns INTEGER

-- Используется процедурный язык расширения для PostgreSQL
language plpgsql
as $$
begin

-- рассчитываем бонус (10% от ЗП)
	return Salary * 0.10;
end;
$$

--Использовать эту функцию в операторе SELECT, чтобы увидеть потенциальный бонус для каждого сотрудника.
select 
	employeeid,
	firstname,
	lastname,
	salary,
	CalculateAnnualBonus (employeeid, salary) as AnnualBonus
from employees

--Представление (View): Создать представление с именем IT_Department_View, которое показывает EmployeeID, FirstName, LastName и Salary только для сотрудников из отдела 'IT'.
create or replace view IT_Department_View as
select 
	employeeid,
	firstname,
	lastname,
	salary
from Employees
where department = 'IT'

select *
from IT_Department_View
