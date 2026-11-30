-- BD02 - Task 2
-- Gym Database

CREATE DATABASE gym;
USE gym;

-- EXERCISE 1: Create tables

-- Create CLIENT table
CREATE TABLE CLIENT (
    client_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    registration_date DATE NOT NULL,
    email VARCHAR(254) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL
);
-- Create EQUIPMENT table
CREATE TABLE EQUIPMENT (
    equipment_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL CHECK (category IN ('Free Weight', 'Cardio', 'Strength')),
    availability BOOLEAN NOT NULL DEFAULT TRUE CHECK (availability IN (TRUE, FALSE)),
    quantity INT NOT NULL CONSTRAINT chk_quantity CHECK (quantity > 0)
);
-- Create RENT table
CREATE TABLE RENT (
rent_id INT PRIMARY KEY,
client_id INT NOT NULL,
equipment_id INT NOT NULL,
start_date DATETIME NOT NULL,
end_date DATETIME NULL,
FOREIGN KEY (client_id) REFERENCES CLIENT(client_id),
FOREIGN KEY (equipment_id) REFERENCES EQUIPMENT(equipment_id)
);

-- EXERCISE 2: Table modifications and user privileges

-- 2.1	Add tier column
ALTER TABLE EQUIPMENT
ADD COLUMN tier VARCHAR(50) NOT NULL
CHECK (tier IN ('Free', 'Normal', 'Premium'));

-- 2.2	Set minimum quantity
ALTER TABLE EQUIPMENT
ADD CONSTRAINT chk_quantity_min
CHECK (quantity >=3);

-- 2.3	Add registration date constraint
ALTER TABLE CLIENT
ADD CONSTRAINT chk_registration_date
CHECK (registration_date > '2026-03-13');

-- 2.4	Set rental time restriction
ALTER TABLE RENT
ADD CONSTRAINT chk_start_time
CHECK (TIME(start_date) BETWEEN '06:00:00' AND '21:00:00');

-- 2.5 Remove original quantity constraint
ALTER TABLE EQUIPMENT
DROP CONSTRAINT chk_quantity;

-- 2.6 Remove phone column
ALTER TABLE CLIENT
DROP COLUMN phone;

-- 2.7 Prevent duplicate equipment names
ALTER TABLE EQUIPMENT
ADD CONSTRAINT uq_equipment_name
UNIQUE (name);

-- 2.8	Create composite primary key
ALTER TABLE RENT
DROP PRIMARY KEY,
ADD PRIMARY KEY (rent_id, client_id, equipment_id);

-- 2.9	Create unique index for active rentals
CREATE UNIQUE INDEX uq_active_rent
ON RENT ((
CASE
WHEN end_date IS NULL THEN client_id
ELSE NULL
END
));

-- 2.10 Rename CLIENT table to MEMBER
ALTER TABLE CLIENT
RENAME TO MEMBER;

-- 2.11 Drop RENT table
DROP TABLE RENT;

-- 2.12 Create user and grant privileges

-- Step 1: Create user
CREATE USER 'Mariana'@'localhost'
IDENTIFIED BY 'necesito_dormir123';

-- Step 2: Grant privileges
GRANT SELECT, INSERT
ON gym.equipment
TO 'Mariana'@'localhost';



