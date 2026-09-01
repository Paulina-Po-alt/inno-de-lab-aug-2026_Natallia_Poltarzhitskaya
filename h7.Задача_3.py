#Задача 3: Безопасный парсинг конфигурации API
#Задание: Написать программу для анализа конфигурации базы данных. Скрипт должен:

# Конфигурационный словарь, полученный от сервиса инициализации
db_config = {
    "connection": {
        "host": "production-db.internal",
        "port": 5432,
        "user": "postgres"
    }
}

#Извлечь значения host и port из вложенного словаря connection.
connection = db_config.get("connection")

connection_host = connection.get("host")
connection_port = connection.get("port")
print(connection_host)
print(connection_port)

# Безопасно проверить наличие ключа ssl_settings. Если этот ключ или вложенный в него параметр ssl_mode отсутствуют, переменная должна принять дефолтное значение verify-full.
ssl_mode = db_config.get("ssl_settings", {}).get("ssl_mode", "verify-full")
print(ssl_mode)

# Изменить значение пользователя (user) во вложенном словаре на admin.
db_config["connection"]["user"] = "admin"
print(db_config)

# Добавить новый параметр max_connections со значением 100 непосредственно во вложенный словарь connection
db_config["connection"]["max_connections"] = 100
print(db_config)

# Вывести обновленное содержимое конфигурации connection, используя итерацию по парам ключ-значение.
db_config = {
    "connection": {
        "host": "production-db.internal",
        "port": 5432,
        "user": "admin",
        "max_connections": 100
    }
}
for key, value in db_config["connection"].items():
    print(f"{key}: {value}")
