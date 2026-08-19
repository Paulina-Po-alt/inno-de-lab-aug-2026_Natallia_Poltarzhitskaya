-- Выводим информацию о заказе
-- и общую сумму всех заказов клиента
SELECT
    order_id,
    customer_id,
    item,
    amount,

    -- Считаем общую сумму заказов каждого клиента
    SUM(amount) OVER (
        PARTITION BY customer_id
    ) AS total_customer_amount

FROM orders;