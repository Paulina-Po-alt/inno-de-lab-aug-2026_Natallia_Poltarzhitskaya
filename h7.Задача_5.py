#Задача 5*: Сборщик метрик инфраструктуры
#Задание: Разработать агрегатор метрик, который обрабатывает список кортежей телеметрии. Программа должна:

# Поток данных телеметрии от серверов кластера
system_telemetry = [
("srv_01", 12.5, 64, "online"),
("srv_02", 85.0, 92, "online"),
("srv_03", 0.0, 0, "offline"),
("srv_04", 45.2, 78, "online"),
("srv_05", 95.1, 99, "online")
]
# Реализация конвейера агрегации метрик

# Распаковать элементы кортежей на переменные: node_name, cpu_load, ram_usage, status.
for node_name, cpu_load, ram_usage, status in system_telemetry:
    print(node_name, cpu_load, ram_usage, status)

# Отфильтровать (проигнорировать) серверы, имеющие статус offline
for node_name, cpu_load, ram_usage, status in system_telemetry:
    if status == "offline":
        continue

    print(node_name, cpu_load, ram_usage, status)

#Сформировать список имен активных серверов.
active_servers = []

for node_name, cpu_load, ram_usage, status in system_telemetry:
    if status == "offline":
        continue

    active_servers.append(node_name)

print(active_servers)

#Рассчитать суммарные показатели активной группы: общее количество работающих серверов, среднюю загрузку CPU (с округлением до двух знаков после запятой) и пиковое (максимальное) значение использования оперативной памяти RAM.
active_servers = []
total_cpu = 0
max_ram = 0

for node_name, cpu_load, ram_usage, status in system_telemetry:

    if status == "offline":
        continue

    active_servers.append(node_name)
    total_cpu += cpu_load
    max_ram = max(max_ram, ram_usage)

active_count = len(active_servers)
average_cpu = round(total_cpu / active_count, 2)
peak_ram = max_ram

print("Количество работающих серверов:", active_count)
print("Средняя загрузка CPU:", average_cpu)
print("Пиковое использование RAM:", peak_ram)