#Задание 3. Безопасная обработка возвратов (Try-Except-Finally)

MAX_RENTAL_BATCH_LIMIT = 150.0
PERFORMANCE_LOG_PREFIX = "[PERF_LOG]"
TIME_DECIMALS = 8
DEFAULT_RETURN_INDEX_BASE = 10.0

from typing import Any

def calculate_overdue_fine(
    movie_title: Any,
    days_overdue: Any,
    fine_rate: Any,
) -> tuple[float, float] | None:
    """Рассчитывает штраф за просрочку и технический индекс оборачиваемости.

    Функция принимает сырые данные, преобразует количество дней просрочки в float и рассчитывает общий штраф и индекс возврата. Некорректные
    типы данных, нерелевантные строковые значения и нулевое количество дней просрочки обрабатываются без аварийного завершения
    функции.

    Args:
        movie_title: Название фильма.
        days_overdue: Количество дней просрочки. Может быть передано в исходном (непроверенном) типе и должно преобразовываться
        в число с плавающей точкой.
        fine_rate: Ставка штрафа за один день просрочки. Может быть передана в исходном типе, совместимом с арифметикой.

    Returns:
        Кортеж из двух значений "(total_fine, return_index)", если расчёт выполнен успешно. Возвращает "None", если входные
        данные имеют неподходящий тип, содержат нерелевантную строку или количество дней просрочки равно нулю.

    Raises:
        Функция не выбрасывает "TypeError", "ValueError" или "ZeroDivisionError" наружу: эти ошибки обрабатываются внутри
        блока "try" с выводом соответствующего сообщения.
    """
    try:
        numeric_days = float(days_overdue)
        total_fine = numeric_days * fine_rate
        return_index = DEFAULT_RETURN_INDEX_BASE / numeric_days

        return float(total_fine), float(return_index)

    except TypeError as error:
        print(
            f"[ОШИБКА ТИПА] Некорректный тип данных для "
            f"'{movie_title}': {error}" 
        )
        return None

    except ValueError as error:
        print(
            f"[ОШИБКА ЗНАЧЕНИЯ] Невозможно преобразовать дни в число "
            f"для '{movie_title}': {error}"
        )
        return None

    except ZeroDivisionError as error:
        print(
            f"[ОШИБКА ДЕЛЕНИЯ НА НОЛЬ] Возврат без просрочки "
            f"для '{movie_title}': {error}"
        )
        return None

    finally:
        print("--- Проверка транзакции возврата завершена ---")


print("=== ПРОВЕРКА ВОЗВРАТОВ ===")

test_data = [
    ("Matrix", 5, 1.5),
    ("Inception", "пять", 2.0),
    ("Avatar", 0, 2.5),
    ("Interstellar", [3], 3.0),
]

for movie_title, days_overdue, fine_rate in test_data:
    result = calculate_overdue_fine(
        movie_title,
        days_overdue,
        fine_rate,
    )

    if result is not None:
        total_fine, return_index = result
        print(
            f"Фильм: '{movie_title}' | "
            f"Итоговый штраф: {total_fine}$ | "
            f"Индекс: {return_index}"
        )

#Для первых трёх случаев вывод будет соответствовать указанному ожидаемому результату. Для Interstellar дополнительно появится сообщение:

#[ОШИБКА ТИПА] Некорректный тип данных для 'Interstellar': float() argument must be a string or a real number, not 'list'
#--- Проверка транзакции возврата завершена ---

#Для Matrix: штраф 5 × 1.5 = 7.5, индекс 10.0 / 5 = 2.0.
