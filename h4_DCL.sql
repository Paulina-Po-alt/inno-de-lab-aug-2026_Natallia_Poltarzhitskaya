--Создать нового пользователя PostgreSQL (роль) с именем hr_user и паролем.
create role hr_user
with password 'hr_user_password'

--Предоставить hr_user право SELECT на таблицу Employees
grant select
on Employees
to hr_user

--Как пользователь-администратор, предоставить hr_user права INSERT и UPDATE на таблицу Employees
grant insert, update
on Employees
to hr_user

