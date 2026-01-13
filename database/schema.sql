
-- schema.sql
-- PostgreSQL schema for Blu-Reserve project

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    ibm_email VARCHAR(255) UNIQUE NOT NULL,
    blu_dollar_balance INT NOT NULL DEFAULT 100,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cafeterias (
    cafeteria_id SERIAL PRIMARY KEY,
    cafeteria_name VARCHAR(100) NOT NULL
);

CREATE TABLE seats (
    seat_id SERIAL PRIMARY KEY,
    cafeteria_id INT REFERENCES cafeterias(cafeteria_id),
    seat_label VARCHAR(20) NOT NULL
);

CREATE TABLE time_slots (
    time_slot_id SERIAL PRIMARY KEY,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL
);

CREATE TABLE reservations (
    reservation_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    seat_id INT REFERENCES seats(seat_id),
    reservation_date DATE NOT NULL,
    time_slot_id INT REFERENCES time_slots(time_slot_id),
    status VARCHAR(20) DEFAULT 'CONFIRMED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    reservation_id INT REFERENCES reservations(reservation_id),
    amount INT NOT NULL,
    payment_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
