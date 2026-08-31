#Задание 6: Калькулятор (Опциональное)

number1 = float(input("Введите первое число: "))
number2 = float(input("Введите второе число: "))

operation = input("Введите операцию (+, -, *, /): ")

if operation == "+":
    result = number1 + number2
elif operation == "-":
    result = number1 - number2
elif operation == "*":
    result = number1 * number2
elif operation == "/":
    if number2 != 0:
        result = number1 / number2
    else:
        print("Ошибка: на ноль делить нельзя!")
        result = None
else:
    print("Ошибка: неизвестнная операция!")
    result = None

if result is not None:
    print(f"Результат: {result}")



