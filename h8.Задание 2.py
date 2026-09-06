#Задание 2. Мониторинг производительности аналитики (Декораторы и Lambda)

MAX_RENTAL_BATCH_LIMIT = 150.0
PERFORMANCE_LOG_PREFIX = "[PERF_LOG]"
TIME_DECIMALS = 8
TOP_CATEGORIES_MESSAGE = "Топ категорий по выручке:"
DEFAULT_RETURN_INDEX_BASE = 10.0

# 2. Использовать Type Hints: аннотировать декоратор с помощью Callable и Any, 
# а данные о выручке жанров — как list[dict[str, str | float]].

from typing import Any, Callable
import time

def performance_logger(
    func: Callable[..., Any]
) -> Callable[..., Any]:
    """Логирует время выполнения переданной функции.

    Args:
        func (Callable[..., Any]): Целевая функция.

    Returns:
        Callable[..., Any]: Обёрнутая функция.
    """

def calculate_genre_revenue(
    genre_revenue: list[dict[str, str | float]]
) -> float:
    """
    Рассчитывает выручку по жанрам.

    Args:
        genre_revenue (list[dict[str, str | float]]): Список словарей с данными о жанрах и их выручке.

    Returns:
        float: Общая выручка.
    """

# 3. Оформить подробный Docstring в стиле Google для декоратора и целевой функции.
def performance_logger( 
        func: Callable[..., Any] 
) -> Callable[..., Any]: 
    """
    Логирует время выполнения целевой функции.  

    Args: 
    func (Callable[..., Any]): Целевая функция, для которой необходимо измерить время выполнения. 

    Returns: 
    Callable[..., Any]: Обёрнутая функция, которая выполняет исходную функцию и дополнительно логирует время её выполнения.
    """

@performance_logger 
def calculate_genre_revenue( 
        genre_revenue: list[dict[str, str | float]] 
        ) -> float: 
    """
    Рассчитывает общую выручку по жанрам. Функция принимает список словарей с информацией о жанрах и соответствующей выручке и
    рассчитывает общую сумму выручки.
    
    Args: 
    genre_revenue (list[dict[str, str | float]]): Список словарей с данными о жанрах и их выручке. 
    
    Returns: 
    float: Общая сумма выручки по всем переданным жанрам. 
    """

#4. Написать кастомный декоратор performance_logger: ○ Принимает целевую функцию func. 
# Сохраняет время начала выполнения (используя time.perf_counter()).
# Выполняет оригинальную функцию с любыми переданными аргументами (*args, **kwargs). 
# Вычисляет время работы и выводит сообщение в формате: <PERFORMANCE_LOG_PREFIX> Функция '<func.__name__>' выполнена за <время> сек. ○ Возвращает результат работы оригинальной функции.

def performance_logger(
    func: Callable[..., Any]
) -> Callable[..., Any]:
    """
    Измеряет время выполнения целевой функции.

    Args:
        func (Callable[..., Any]): Целевая функция, время выполнения которой необходимо измерить.

    Returns:
        Callable[..., Any]: Обёрнутая функция, которая выполняет исходную функцию.
    """

    def wrapper(*args: Any, **kwargs: Any) -> Any:
        """
        Выполняет функцию и измеряет время её работы.

        Args:
            *args (Any): Позиционные аргументы целевой функции.
            **kwargs (Any): Именованные аргументы целевой функции.

        Returns:
            Any: Результат выполнения целевой функции.
        """

        start_time = time.perf_counter()
        result = func(*args, **kwargs)

        execution_time = round(
            time.perf_counter() - start_time,
            TIME_DECIMALS
        )

        print(
            f"{PERFORMANCE_LOG_PREFIX} "
            f"Функция '{func.__name__}' выполнена за "
            f"{execution_time} сек."
        )

        return result

    return wrapper

# 5. Написать основную функцию get_sorted_report, обернутую декоратором @performance_logger:
#○ Принимает список словарей (данные по выручке жанров).
#○ Сортирует список по убыванию ключа total_sales с использованием встроенной функции sorted() и lambda-выражения.
#○ Возвращает отсортированный список.

@performance_logger
def get_sorted_report(
    genre_revenue: list[dict[str, str | float]]
) -> list[dict[str, str | float]]:
    """Сортирует данные о выручке жанров по убыванию.

    Args:
        genre_revenue (list[dict[str, str | float]]): Список словарей
            с данными о категориях и их общей выручке.

    Returns:
        list[dict[str, str | float]]: Отсортированный список данных
            о выручке жанров.
    """

    sorted_report = sorted(
        genre_revenue,
        key=lambda item: item["total_sales"],
        reverse=True
    )

    return sorted_report


print("=== ТЕСТИРОВАНИЕ ПРОИЗВОДИТЕЛЬНОСТИ ===")

# ТЕСТ 1
test_data_1 = [
    {"category": "Action", "total_sales": 4311.85},
    {"category": "Animation", "total_sales": 4656.30},
    {"category": "Children", "total_sales": 3655.55}
]

print("--- ТЕСТ 1 ---")

result_1 = get_sorted_report(test_data_1)

print(TOP_CATEGORIES_MESSAGE)

for index, item in enumerate(result_1, start=1):
    print(f"{index}. {item['category']}: {item['total_sales']}")


# ТЕСТ 2
test_data_2 = [
    {"category": "Classics", "total_sales": 1200.10},
    {"category": "Comedy", "total_sales": 4000.00},
    {"category": "Documentary", "total_sales": 4000.00}
]

print("--- ТЕСТ 2 ---")

result_2 = get_sorted_report(test_data_2)

print(TOP_CATEGORIES_MESSAGE)

for index, item in enumerate(result_2, start=1):
    print(f"{index}. {item['category']}: {item['total_sales']}")


# ТЕСТ 3
test_data_3 = [
    {"category": "Drama", "total_sales": 500.00}
]

print("--- ТЕСТ 3 ---")

result_3 = get_sorted_report(test_data_3)

print(TOP_CATEGORIES_MESSAGE)

for index, item in enumerate(result_3, start=1):
    print(f"{index}. {item['category']}: {item['total_sales']}")
