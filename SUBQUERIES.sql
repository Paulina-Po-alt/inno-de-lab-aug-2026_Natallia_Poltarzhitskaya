/*SUBQUERIES
Задача 1
Найдите всех клиентов, которые сделали заказ с максимальной суммой.*/

-- Выбрать клиента (имя) + сумму покупки
SELECT 
    c.first_name,
    c.last_name,
    o.amount

--берем данные из таблицы customers
FROM customers c

Присоединяем таблицу orders по идентификатору consumer_id
JOIN orders o
    ON c.customer_id = o.customer_id

-- Используем подзапрос для определения максимальной загрузки
-- Оставляем только заказ с максимальной суммой
WHERE o.amount = (SELECT MAX(amount) FROM orders)