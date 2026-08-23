--Создать новую таблицу с именем Departments со столбцами: DepartmentID (SERIAL PRIMARY KEY), DepartmentName (VARCHAR(50), UNIQUE, NOT NULL), Location (VARCHAR(50)).
create table Departments (
	DepartmentID SERIAL PRIMARY KEY,
	DepartmentName VARCHAR(50) UNIQUE NOT NULL,
	Location VARCHAR(50)
)

--Изменить таблицу Employees, добавив новый столбец с именем Email (VARCHAR(100))
alter table Employees 
add column Email VARCHAR(100)


select *
from employees

--Заполнить столбец Email для всех текущих сотрудников уникальными значениями (например, через UPDATE)
update Employees
set Email = 'taylorjohn@gmail.com'
where firstname = 'John'
and lastname = 'Taylor';

update Employees
set Email = 'wilsonmaria@gmail.com'
where firstname = 'Maria'
and lastname = 'Wilson';

update Employees
set email = 'jonsonbob@gmail.com'
where firstname = 'Bob'
and lastname = 'Johnson';

update Employees
set email = 'browncharlie@gmail.com'
where firstname = 'Charlie'
and lastname = 'Brown';

update Employees
set email = 'princediana@gmail.com'
where firstname = 'diana'
and lastname = 'Prince';

update Employees
set email = 'Smithalice@gmail.com'
where firstname = 'Alice'
and lastname = 'Smith'

--Добавить ограничение UNIQUE к столбцу Email в таблице Employees
alter table Employees
ADD CONSTRAINT employees_email_unique UNIQUE (Email)

--Переименовать столбец Location в таблице Departments в OfficeLocation.
ALTER TABLE Departments
RENAME COLUMN Location TO OfficeLocation;