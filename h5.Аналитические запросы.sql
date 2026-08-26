--Какой тариф самый выгодный? 
--Сравниваем показатели по общей выручке и средней стоимости
select
	dt.tariff_name,
	dt.tariff_type,
	SUM(ft.final_amount) as общая_выручка,
	AVG(ft.final_amount) as средняя_выручка
from fact_trip ft 
join dim_tariff dt 
	on ft.tariff_sk = dt.tariff_sk
group by dt.tariff_name, dt.tariff_type
order by общая_выручка desc

--Топ-10 пользователей
--Подсчитываем общую сумму расходов и отслеживаем по имени, городу, стране
select
	u.full_name,
    u.city,
    u.country,
    count(*) as trips_count,
    sum(ft.duration_minutes) as total_minutes,
    sum(ft.final_amount) as total_spent
FROM fact_trip ft
JOIN dim_user u
    ON ft.user_sk = u.user_sk
GROUP BY
    u.full_name,
    u.city,
    u.country
ORDER BY total_spent DESC
LIMIT 10; 

--Какие модели самокатов самые популярные?
--Сравниваем затраченную сумму со средней стоимостью
SELECT
    ds.model,
    COUNT(*) AS trips_count,
    SUM(ft.duration_minutes) AS total_minutes,
    SUM(ft.final_amount) AS total_revenue,
    AVG(ft.final_amount) AS avg_trip_amount
FROM fact_trip ft
JOIN dim_scooter ds
    ON ft.scooter_sk = ds.scooter_sk
GROUP BY ds.model
ORDER BY trips_count DESC;

--4)	Какой канал продаж наиболее успешен?
SELECT
    o.sales_channel,
    COUNT(*) AS trips_count,
    SUM(ft.final_amount) AS total_revenue,
    AVG(ft.final_amount) AS avg_trip_amount
FROM fact_trip ft
JOIN dim_user du
    ON ft.user_sk = du.user_sk
JOIN dim_order o
    ON ft.order_sk = o.order_sk
GROUP BY
    o.sales_channel
ORDER BY total_revenue DESC;