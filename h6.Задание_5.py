#Задание 5: Игра «Угадай число»

import random

secret_number = random.randint(1, 20)
attempts = 5
attempt_number = 1

print("Я загадал число от 1 до 20. У тебя 5 попыток")

while attempts > 0:
    guess = int(input(f"Попытка {attempt_number}. Введите число: "))

    if guess < secret_number:
        print(f"Слишком мало! Осталось попыток: {attempts - 1}")

    elif guess > secret_number:
        print(f"Слишком много! Осталось попыток: {attempts - 1}")

    else:
        print(f"Ты угадал! Отличная работа!")
        break


