#Задание 1. Расчет стоимости оптовой аренды фильмов

MAX_RENTAL_BATCH_LIMIT = 150.0
PERFORMANCE_LOG_PREFIX = "[PERF_LOG]"
TIME_DECIMALS = 8
DEFAULT_RETURN_INDEX_BASE = 10.0

#Расчет стоимости оптовой аренды фильмов
def calculate_rental_batch(
        quantity: int,
        rental_rate: float,
        discount: float = 0.0
) -> tuple[float, bool]: 
    """ Расчет стоимости партии дисков

    Args:
        quantity (int): Количество дисков.
        rental_rate (float): "Стоимость аренды одного диска".
        discount (float=0.0): Скидка (по умолчанию 0).

    Returns:
        tuple[float, bool]: Возврат: кортеж (final_sum).
    
    """

    final_sum = round(quantity * rental_rate * (1 - discount), 2 )
    is_limit_exceeded = final_sum > MAX_RENTAL_BATCH_LIMIT

    return final_sum, is_limit_exceeded

print("===ОТЧЕТ ПО ПАРТИЯМ АРЕНДЫ===")

batch_1 = calculate_rental_batch(30, 2.99) # =final_sum
print("Партия 1 (Academy Dinosaur): " 
    f"Сумма {batch_1[0]}$. " f"Превышение лимита: {batch_1[1]}")

batch_2 = calculate_rental_batch(40, 4.99, 0.10)
print("Партия 2 (Affair Prejudice): "
    f"Сумма {batch_2[0]}$. " f"Превышение лимита: {batch_2[1]}")
    
batch_3 = calculate_rental_batch(10, 1.99)
print("Партия 3 (Agent Truman): "
    f"Сумма {batch_3[0]}$. " f"Превышение лимита: {batch_3[1]}")

batch_4 = calculate_rental_batch(50, 3.50, 0.20)
print("Партия 4 (African Egg): "
    f"Сумма {batch_4[0]}$. " f"Превышение лимита: {batch_4[1]}")