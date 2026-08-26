CREATE TABLE dim_date (
    date_sk INTEGER PRIMARY KEY,
    full_date DATE NOT NULL,
    day INTEGER,
    month INTEGER,
    month_name VARCHAR(20),
    quarter INTEGER,
    year INTEGER,
    day_of_week INTEGER,
    is_weekend BOOLEAN
);

CREATE TABLE dim_user (
    user_sk INTEGER PRIMARY KEY,
    user_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    age_group VARCHAR(20),
    city VARCHAR(100),
    registration_date DATE,
    customer_segment VARCHAR(50)
);

CREATE table dim_scooter (
    scooter_sk INTEGER PRIMARY KEY,
    source_scooter_id INTEGER,
    model VARCHAR(100),
    status VARCHAR(50),
    purchase_date DATE,
    battery_capacity DECIMAL(10,2),
    city VARCHAR(100)
);

CREATE TABLE dim_order (
    order_sk INTEGER PRIMARY KEY,
    source_order_id INTEGER,
    order_status VARCHAR(50),
    payment_method VARCHAR(50),
    order_date DATE
);

CREATE TABLE dim_location (
    location_sk INTEGER PRIMARY KEY,
    city VARCHAR(100),
    district VARCHAR(100),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    zone_type VARCHAR(50)
);

CREATE TABLE dim_tariff (
    tariff_sk INTEGER PRIMARY KEY,
    tariff_id INTEGER,
    tariff_name VARCHAR(100),
    tariff_type VARCHAR(50),
    base_price DECIMAL(10,2),
    price_per_minute DECIMAL(10,2)
);

CREATE TABLE fact_trip (
    trip_id INTEGER PRIMARY KEY,
    date_sk INTEGER NOT NULL,
    user_sk INTEGER NOT NULL,
    scooter_sk INTEGER NOT NULL,
    order_sk INTEGER NOT NULL,
    start_location_sk INTEGER NOT NULL,
    end_location_sk INTEGER NOT NULL,
    tariff_sk INTEGER NOT NULL,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    duration_minutes INTEGER,
    distance_km DECIMAL(10,2),
    amount DECIMAL(10,2),
    discount_amount DECIMAL(10,2),
    final_amount DECIMAL(10,2)
);

ALTER TABLE fact_trip
ADD CONSTRAINT fk_fact_trip_date
FOREIGN KEY (date_sk)
REFERENCES dim_date(date_sk);

ALTER TABLE fact_trip
ADD CONSTRAINT fk_fact_trip_user
FOREIGN KEY (user_sk)
REFERENCES dim_user(user_sk);

ALTER TABLE fact_trip
ADD CONSTRAINT fk_fact_trip_scooter
FOREIGN KEY (scooter_sk)
REFERENCES dim_scooter(scooter_sk);

ALTER TABLE fact_trip
ADD CONSTRAINT fk_fact_trip_order
FOREIGN KEY (order_sk)
REFERENCES dim_order(order_sk);

ALTER TABLE fact_trip
ADD CONSTRAINT fk_fact_trip_start_location
FOREIGN KEY (start_location_sk)
REFERENCES dim_location(location_sk);

ALTER TABLE fact_trip
ADD CONSTRAINT fk_fact_trip_end_location
FOREIGN KEY (end_location_sk)
REFERENCES dim_location(location_sk);

ALTER TABLE fact_trip
ADD CONSTRAINT fk_fact_trip_tariff
FOREIGN KEY (tariff_sk)
REFERENCES dim_tariff(tariff_sk);

SELECT
    tc.constraint_name,
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS referenced_table,
    ccu.column_name AS referenced_column
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
    AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_name = 'fact_trip';

ALTER TABLE fact_trip
DROP CONSTRAINT fk_fact_trip_date;

ALTER TABLE fact_trip
DROP CONSTRAINT fk_fact_trip_user;

ALTER TABLE fact_trip
DROP CONSTRAINT fk_fact_trip_scooter;

ALTER TABLE fact_trip
DROP CONSTRAINT fk_fact_trip_order;

ALTER TABLE fact_trip
DROP CONSTRAINT fk_fact_trip_start_location;

ALTER TABLE fact_trip
DROP CONSTRAINT fk_fact_trip_end_location;

ALTER TABLE fact_trip
DROP CONSTRAINT fk_fact_trip_tariff;

SELECT
    tc.constraint_name,
    kcu.column_name,
    ccu.table_name AS referenced_table,
    ccu.column_name AS referenced_column
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage ccu
    ON ccu.constraint_name = tc.constraint_name
    AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_name = 'fact_trip'
ORDER BY tc.constraint_name;