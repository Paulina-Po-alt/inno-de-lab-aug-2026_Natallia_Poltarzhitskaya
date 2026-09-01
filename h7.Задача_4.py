# Задача 4: Аудит прав доступа и дедупликация
# Задание: Написать модуль аудита безопасности, который выполняет следующие операции:

# Список ролей, переданный в запросе на авторизацию (содержит повторы)
requested_roles = ["guest", "developer", "guest", "admin", "developer", "guest"]
# Набор обязательных ролей для выполнения административных функций
required_admin_roles = {"admin", "security_officer", "audit_manager"}

# Преобразует список запрошенных ролей во множество для мгновенного удаления дубликатов.
requested_roles_set = set(requested_roles)
print(requested_roles)

# Определяет роли, которые одновременно присутствуют как в списке уникальных запрошенных, так и в списке обязательных административных ролей (пересечение множеств).
admin_roles = set(requested_roles) & set(required_admin_roles)
print(admin_roles)

#Вычисляет недостающие административные роли, которые не были запрошены пользователем (разность множеств).
missing_admin_roles = required_admin_roles - requested_roles_set
print(missing_admin_roles)

#Проверяет наличие роли security_officer в дедуплицированном множестве запрошенных ролей с помощью высокопроизводительного оператора членства, выполняющегося за время O(1).
has_security_officer = "security_officer" in requested_roles_set
print(has_security_officer)