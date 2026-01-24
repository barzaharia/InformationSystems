CREATE DATABASE IF NOT EXISTS flytau;
USE flytau;

CREATE TABLE registered_users (
    registered_user_email VARCHAR(45) NOT NULL,
    passport_number VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    registration_date DATE NOT NULL,
    birth_date DATE NOT NULL,
    password VARCHAR(45) NOT NULL,
    PRIMARY KEY (registered_user_email),
    UNIQUE (passport_number)
);

CREATE TABLE guests (
    guest_email VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    PRIMARY KEY (guest_email)
);

CREATE TABLE phone_numbers (
    phone_number VARCHAR(45) NOT NULL,
    registered_user_email VARCHAR(45),
    guest_email VARCHAR(45),
    PRIMARY KEY (phone_number),
    FOREIGN KEY (registered_user_email)
        REFERENCES registered_users(registered_user_email),
    FOREIGN KEY (guest_email)
        REFERENCES guests(guest_email),
    CHECK (
        (registered_user_email IS NOT NULL AND guest_email IS NULL)
        OR
        (registered_user_email IS NULL AND guest_email IS NOT NULL)
    )
);






CREATE TABLE airplanes (
    airplane_id VARCHAR(45) NOT NULL,
    purchase_date DATE NOT NULL,
    manufacturer VARCHAR(45) NOT NULL,
    airplane_size VARCHAR(45) NOT NULL,
    PRIMARY KEY (airplane_id)
);

CREATE TABLE airports (
    airport_id VARCHAR(45) NOT NULL,
    country VARCHAR(45) NOT NULL,
    city VARCHAR(45) NOT NULL,
    airport_name VARCHAR(45) NOT NULL,
    PRIMARY KEY (airport_id)
);

CREATE TABLE routes (
    origin_airport_id VARCHAR(45) NOT NULL,
    destination_airport_id VARCHAR(45) NOT NULL,
    flight_duration TIME NOT NULL,
    PRIMARY KEY (origin_airport_id, destination_airport_id),
    FOREIGN KEY (origin_airport_id)
        REFERENCES airports(airport_id),
    FOREIGN KEY (destination_airport_id)
        REFERENCES airports(airport_id)
);

CREATE TABLE managers (
    manager_id VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    phone_number VARCHAR(45) NOT NULL,
    start_work_date DATE NOT NULL,
    city VARCHAR(45) NOT NULL,
    street VARCHAR(45) NOT NULL,
    house_number VARCHAR(45) NOT NULL,
    password VARCHAR(45) NOT NULL,
    PRIMARY KEY (manager_id)
);

CREATE TABLE flights (
    flight_id VARCHAR(45) NOT NULL,
    airplane_id VARCHAR(45) NOT NULL,
    manager_id VARCHAR(45) NOT NULL,
    origin_airport_id VARCHAR(45) NOT NULL,
    destination_airport_id VARCHAR(45) NOT NULL,
    departure_date DATE NOT NULL,
    departure_time TIME NOT NULL,
    arrival_date DATE NOT NULL,
    arrival_time TIME NOT NULL,
    flight_status VARCHAR(45) NOT NULL DEFAULT 'active',
    PRIMARY KEY (flight_id),
    FOREIGN KEY (airplane_id)
        REFERENCES airplanes(airplane_id),
    FOREIGN KEY (manager_id)
        REFERENCES managers(manager_id),
    FOREIGN KEY (origin_airport_id)
        REFERENCES airports(airport_id),
    FOREIGN KEY (destination_airport_id)
        REFERENCES airports(airport_id),
    FOREIGN KEY (origin_airport_id, destination_airport_id)
        REFERENCES routes(origin_airport_id, destination_airport_id)
);

CREATE TABLE reservations (
    reservation_code VARCHAR(45) NOT NULL,
    flight_id VARCHAR(45) NOT NULL,
    registered_user_email VARCHAR(45) NULL,
    guest_email VARCHAR(45) NULL,
    reservation_status VARCHAR(45) NOT NULL,
    reservation_date DATE NOT NULL,
    reservation_time TIME NOT NULL,
    business_class_cost DECIMAL(10,2) NOT NULL DEFAULT 0,
    economy_class_cost DECIMAL(10,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (reservation_code),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (registered_user_email)
        REFERENCES registered_users(registered_user_email),
    FOREIGN KEY (guest_email)
        REFERENCES guests(guest_email),
    CHECK (
        (registered_user_email IS NOT NULL AND guest_email IS NULL)
        OR
        (registered_user_email IS NULL AND guest_email IS NOT NULL)
    )
);

CREATE TABLE seats (
    seat_row INT NOT NULL,
    seat_col VARCHAR(10) NOT NULL,
    flight_id VARCHAR(45) NOT NULL,
    reservation_code VARCHAR(45),
    seat_class VARCHAR(45) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    availability VARCHAR(45) NOT NULL,
    PRIMARY KEY (flight_id, seat_row, seat_col),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (reservation_code)
        REFERENCES reservations(reservation_code)
);


CREATE TABLE pilots (
    pilot_id VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    phone_number VARCHAR(45) NOT NULL,
    start_work_date DATE NOT NULL,
    city VARCHAR(45) NOT NULL,
    street VARCHAR(45) NOT NULL,
    house_number VARCHAR(45) NOT NULL,
    certification VARCHAR(45) ,
    PRIMARY KEY (pilot_id)
);

CREATE TABLE flight_attendants (
    attendant_id VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    phone_number VARCHAR(45) NOT NULL,
    start_work_date DATE NOT NULL,
    city VARCHAR(45) NOT NULL,
    street VARCHAR(45) NOT NULL,
    house_number VARCHAR(45) NOT NULL,
    certification VARCHAR(45) ,
    PRIMARY KEY (attendant_id)
);


CREATE TABLE pilots_in_flight (
    flight_id VARCHAR(45) NOT NULL,
    pilot_id VARCHAR(45) NOT NULL,
    PRIMARY KEY (flight_id, pilot_id),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (pilot_id)
        REFERENCES pilots(pilot_id)
);

CREATE TABLE flight_attendants_in_flight (
    flight_id VARCHAR(45) NOT NULL,
    attendant_id VARCHAR(45) NOT NULL,
    PRIMARY KEY (flight_id, attendant_id),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (attendant_id)
        REFERENCES flight_attendants(attendant_id)
);


