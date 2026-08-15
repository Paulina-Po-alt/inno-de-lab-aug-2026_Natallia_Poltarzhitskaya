# Homework 2

## Часть 1: Выбор сценария

**Сервис аренды электросамокатов**: отслеживание пользователей, самокатов, парковочных зон и совершенных поездок.

---

## Часть 2: Проектирование базы данных и документация

### 1. Сущности и атрибуты

В базе данных используются следующие сущности:

- **Пользователи (`Users`)**: `user_id`, `name`, `surname`, `phone`
- **Самокаты (`Scooters`)**: `scooter_id`, `serial_number`, `model`, `status`, `parking_zone_id`
- **Парковочные зоны (`Parking_zones`)**: `parking_zone_id`, `name`, `address`, `status`
- **Совершенные поездки (`Trips`)**: `trip_id`, `user_id`, `scooter_id`, `start_time`, `end_time`, `cost`

---

### 2. Проектирование таблиц

#### 2.1. Пользователи (`Users`)

**Description:**  
Хранит информацию обо всех зарегистрированных клиентах сервиса аренды: персональные данные и контактную информацию.

**Attributes:**

| Attribute | Data type | Constraints |
|---|---|---|
| `user_id` | `INTEGER` | PK, UNIQUE |
| `name` | `VARCHAR(100)` | NOT NULL |
| `surname` | `VARCHAR(100)` | NOT NULL |
| `phone` | `VARCHAR(13)` | UNIQUE |

**Constraints:**

- `PK_Users`: `PRIMARY KEY (user_id)`
- `UQ_Users_Phone`: `UNIQUE (phone)`
- `NN_Users_Name`: `name IS NOT NULL`
- `NN_Users_Surname`: `surname IS NOT NULL`

---

#### 2.2. Самокаты (`Scooters`)

**Description:**  
Содержит информацию о самокатах сервиса, доступных для аренды: модель, серийный номер и текущий статус.

**Attributes:**

| Attribute | Data type | Constraints |
|---|---|---|
| `scooter_id` | `INTEGER` | PK, UNIQUE |
| `parking_zone_id` | `INTEGER` | FK |
| `serial_number` | `VARCHAR(20)` | UNIQUE, NOT NULL |
| `model` | `VARCHAR(100)` | NOT NULL |
| `status` | `VARCHAR(20)` | NOT NULL |

**Constraints:**

- `PK_Scooters`: `PRIMARY KEY (scooter_id)`
- `FK_Scooters_Parking_zone`: `FOREIGN KEY (parking_zone_id) REFERENCES Parking_zones(parking_zone_id)`
- `UQ_Scooters_Serial_number`: `UNIQUE (serial_number)`
- `NN_Scooters_Serial_number`: `serial_number IS NOT NULL`
- `NN_Scooters_Model`: `model IS NOT NULL`
- `NN_Scooters_Status`: `status IS NOT NULL`

---

#### 2.3. Парковочные зоны (`Parking_zones`)

**Description:**  
Содержит информацию о разрешенных местах для парковки самокатов: название, адрес и статус зоны.

**Attributes:**

| Attribute | Data type | Constraints |
|---|---|---|
| `parking_zone_id` | `INTEGER` | PK, UNIQUE |
| `name` | `VARCHAR(100)` | UNIQUE |
| `address` | `VARCHAR(255)` | NOT NULL |
| `status` | `VARCHAR(20)` | NOT NULL |

**Constraints:**

- `PK_Parking_zones`: `PRIMARY KEY (parking_zone_id)`
- `UQ_Parking_zones_Name`: `UNIQUE (name)`
- `NN_Parking_zones_Address`: `address IS NOT NULL`
- `NN_Parking_zones_Status`: `status IS NOT NULL`

---

#### 2.4. Совершенные поездки (`Trips`)

**Description:**  
Хранит информацию о совершенных поездках, включая пользователя, использованный самокат, время начала и окончания поездки и ее стоимость.

**Attributes:**

| Attribute | Data type | Constraints |
|---|---|---|
| `trip_id` | `INTEGER` | PK |
| `user_id` | `INTEGER` | FK, NOT NULL |
| `scooter_id` | `INTEGER` | FK, NOT NULL |
| `start_time` | `DATETIME` | NOT NULL |
| `end_time` | `DATETIME` | NOT NULL |
| `cost` | `DECIMAL(10,2)` | NOT NULL |

**Constraints:**

- `PK_Trips`: `PRIMARY KEY (trip_id)`
- `FK_Trips_User`: `FOREIGN KEY (user_id) REFERENCES Users(user_id)`
- `FK_Trips_Scooter`: `FOREIGN KEY (scooter_id) REFERENCES Scooters(scooter_id)`
- `NN_Trips_User_id`: `user_id IS NOT NULL`
- `NN_Trips_Scooter_id`: `scooter_id IS NOT NULL`
- `NN_Trips_Start_time`: `start_time IS NOT NULL`
- `NN_Trips_End_time`: `end_time IS NOT NULL`
- `NN_Trips_Cost`: `cost IS NOT NULL`

---

### 3. Взаимосвязи между сущностями

#### 3.1. Пользователи и самокаты

**Пользователи (`Users`) и самокаты (`Scooters`) связаны отношением «многие-ко-многим» (M:N), реализованным через ассоциативную сущность «Совершенные поездки» (`Trips`).**

- Один пользователь может совершить множество поездок.
- Один пользователь может использовать разные самокаты.
- Один самокат может быть использован в поездках разными пользователями.
- Связь реализуется посредством внешних ключей:
  - `Trips.user_id` → `Users.user_id`
  - `Trips.scooter_id` → `Scooters.scooter_id`

Таким образом, таблица `Trips` является промежуточной сущностью, реализующей связь M:N между `Users` и `Scooters`.

#### 3.2. Парковочные зоны и самокаты

**Парковочные зоны (`Parking_zones`) и самокаты (`Scooters`) связаны отношением «один-ко-многим» (1:N).**

- Одна парковочная зона может содержать несколько самокатов.
- Каждый самокат может быть привязан не более чем к одной парковочной зоне.
- Связь реализуется посредством внешнего ключа `Scooters.parking_zone_id`, ссылающегося на `Parking_zones.parking_zone_id`.

---

## Часть 3: ER-диаграмма

Ниже представлена ER-диаграмма базы данных сервиса аренды электросамокатов.

![ER-диаграмма базы данных](er_diagram.png)

### Условные обозначения

- `PK` — первичный ключ
- `FK` — внешний ключ
- `1` — связь «один»
- `N` — связь «многие»

### Структура связей

```text
Users (1) ──────── (N) Trips (N) ──────── (1) Scooters
                                              │
                                              │ N
                                              │
                                              │ 1
                                              ▼
                                      Parking_zones
```

### Итоговая структура базы данных

База данных состоит из четырех основных таблиц:

1. `Users` — хранит информацию о пользователях сервиса.
2. `Scooters` — хранит информацию о самокатах и их текущих парковочных зонах.
3. `Parking_zones` — хранит информацию о разрешенных парковочных зонах.
4. `Trips` — хранит информацию о совершенных поездках и связывает пользователей с самокатами.

Основные отношения между таблицами:

- `Users` **1:N** `Trips`
- `Scooters` **1:N** `Trips`
- `Parking_zones` **1:N** `Scooters`
- `Users` **M:N** `Scooters` через `Trips`