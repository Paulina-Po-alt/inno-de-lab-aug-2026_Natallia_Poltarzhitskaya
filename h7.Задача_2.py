# Задание: Дан список сырых строк, представляющих транзакции в формате СТАТУС:СУММА. Требуется написать однострочное выражение (генератор списка), которое:

# Список транзакций, полученных от платежного шлюза
raw_transactions = ["SUCCESS:100", "FAILED:50", "SUCCESS:-10", "SUCCESS:0", "SUCCESS:250", "ERROR:200"]
# Реализация фильтрации в одну строку с помощью List Comprehension

# Отсеивает все транзакции, не имеющие статус SUCCESS.
raw_transactions = ["SUCCESS:100", "FAILED:50", "SUCCESS:-10", "SUCCESS:0", "SUCCESS:250", "ERROR:200"]
success_transactions = [transaction for transaction in raw_transactions if transaction.startswith("SUCCESS")]
print(success_transactions)

# Извлекает числовое значение суммы платежа.
amounts = [int(transaction.split(":")[1]) for transaction in success_transactions]
print(amounts)

# Исключает аномальные транзакции с неположительной суммой (меньше или равной нулю).
positive_amonts = [amount for amount in amounts if amount > 0]
print(positive_amonts)

# Преобразует корректные суммы в целочисленный тип данных (int).
amounts_int = [int(amount) for amount in positive_amonts]
print(amounts_int)