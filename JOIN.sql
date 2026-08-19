/*Задача 1
Получите список заказов вместе с именем клиента, который сделал заказ.*/

-- Выводим имя, фамилию, название товара и сумму заказа
SELECT 
    c.first_name,
    c.last_name, 
    o.item,
    o.amount

-- Берем данные из таблицы customers, c - псевдоним
FROM customers c

-- Соединяем с таблицей orders по идентификатору клиента, o - псевдоним
JOIN orders o
    on c.customer_id = o.customer_id

-- Показываем только заказы, которые совершены (указана сумма)
WHERE o.amount IS NOT NULL

/*Задача 2
Выведите список доставок со статусом и именем клиента.*/

-- Выводим статус доставки, имяб фамилию клиента
SELECT s.status, c.first_name, c.last_name

-- Берем данные из таблицы shippings, s - псевдоним
FROM Shippings

-- Соединяем с таблицей customers по идентификатору клиента
JOIN customers c 
    ON s.customer = c.customer_id