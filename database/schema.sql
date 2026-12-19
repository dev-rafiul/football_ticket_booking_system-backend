-- Football Ticket Booking System
-- PostgreSQL schema
-- Run this file while connected to the football_ticket_booking database.

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS matches;
DROP TABLE IF EXISTS users;


-- Step 2: Create Users Table



CREATE TABLE users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(30) NOT NULL
        CHECK (role IN ('Ticket Manager', 'Football Fan')),
    phone_number VARCHAR(20)
);


-- Step 3: Create Matches Table


CREATE TABLE matches (
    match_id INT PRIMARY KEY,
    fixture VARCHAR(150) NOT NULL,
    tournament_category VARCHAR(50) NOT NULL,
    base_ticket_price NUMERIC(10, 2) NOT NULL
        CHECK (base_ticket_price >= 0),
    match_status VARCHAR(30) NOT NULL
        CHECK (match_status IN ('Available', 'Selling Fast', 'Sold Out', 'Postponed'))
);


-- Step 4: Create Bookings Table



CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    match_id INT NOT NULL,
    seat_number VARCHAR(20),
    payment_status VARCHAR(30)
        CHECK (payment_status IN ('Pending', 'Confirmed', 'Cancelled', 'Refunded')),
    total_cost NUMERIC(10, 2) NOT NULL
        CHECK (total_cost >= 0),

    CONSTRAINT fk_booking_user
        FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_booking_match
        FOREIGN KEY (match_id) REFERENCES matches(match_id),
    CONSTRAINT uq_match_seat
        UNIQUE (match_id, seat_number)
);