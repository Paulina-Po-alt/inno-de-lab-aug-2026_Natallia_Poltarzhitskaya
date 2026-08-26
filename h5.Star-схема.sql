create table dim_date (
    date_sk INTEGER primary key,
    source_date_id INTEGER,
    year INTEGER,
    month INTEGER,
    day INTEGER,
    week INTEGER
);

create table dim_user (
	user_sk INTEGER primary key,
	source_user_id INTEGER,
	full_name VARCHAR(200) not null,
	city VARCHAR(100),
	country VARCHAR(100)
);

create table dim_scooter (
	scooter_sk INTEGER primary key,
	source_scooter_id INTEGER,
	model VARCHAR(100),
	status VARCHAR(50),
	country VARCHAR(100),
	price DECIMAL(10,2)
);

create table dim_order (
	order_sk integer primary key,
	source_order_id INTEGER,
	status VARCHAR(50),
	way_to_pay VARCHAR(50),
	sales_channel VARCHAR(50)
);

create table dim_tariff (
	tariff_sk integer primary key,
	source_tariff_id INTEGER,
	tariff_name VARCHAR(100),
	tariff_type VARCHAR(50),
	price_per_minute DECIMAL(10,2)
);

create table fact_trip (
	trip_sk INTEGER primary key,
	date_sk INTEGER not null,
	user_sk INTEGER not null,
	scooter_sk INTEGER not null,
	order_sk INTEGER not null,
	tariff_sk INTEGER not null,
	start_time timestamp,
	end_time timestamp,
	duration_minutes INTEGER,
	final_amount DECIMAL(10,2),
    constraint fk_trip_date foreign key (date_sk) references dim_date(date_sk),
    constraint fk_trip_user foreign key (user_sk) references dim_user(user_sk),
    constraint fk_trip_scooter foreign key (scooter_sk) references dim_scooter(scooter_sk),
    constraint fk_trip_order foreign key (order_sk) references dim_order(order_sk),
    constraint fk_trip_tariff foreign key (tariff_sk) references dim_tariff(tariff_sk)	
)

DROP TABLE IF EXISTS fact_trip CASCADE;

