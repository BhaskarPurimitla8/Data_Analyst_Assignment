# databse creation
CREATE DATABASE hotel_db;
USE hotel_db;

# Users table creation
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);

# Bookings table creation

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


# booking_commercials table creation

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

# Items table creation

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

# Inserting values into users table

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'Vamsi', '9876543210', 'vamsi@example.com', '2-33, Street 1, Addanki'),
('31abxkly-88trmn', 'Sudesh', '9123456780', 'sudesh@example.com', '5-12, Street 2, Ongole'),
('41pqrsuv-55lmno', 'Balakrishna', '9988776655', 'balakrishna@example.com', '7-45, Street 3, Guntur'),
('51ghijkl-22pqrs', 'Srinadh', '9012345678', 'srinadh@example.com', '1-22, Street 4, Vijayawada'),
('61mnopqr-33tuvw', 'Bhaskar', '9090909090', 'bhaskar@example.com', '9-88, Street 5, Hyderabad');

SELECT * FROM users;

# Inserting values into bookings table

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-11a2b-77kl', '2021-10-05 10:15:00', 'rm-cde2-xys45', '31abxkly-88trmn'),
('bk-22b3c-88mn', '2021-11-10 14:20:00', 'rm-zx12-rt567', '41pqrsuv-55lmno'),
('bk-33c4d-99pq', '2021-11-18 09:45:00', 'rm-lm98-gh123', '51ghijkl-22pqrs'),
('bk-44d5e-10rs', '2021-12-02 20:10:00', 'rm-op56-uv999', '61mnopqr-33tuvw'),
('bk-55e6f-21tu', '2021-12-20 11:00:00', 'rm-xy78-kl456', '21wrcxuy-67erfn'),
('bk-66f7g-32vw', '2021-11-25 18:30:00', 'rm-ab12-cd789', '41pqrsuv-55lmno');

SELECT * FROM bookings;
SET sql_safe_updates=1;

# inserting values into Items table

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18.00),
('itm-a07vh-aer8', 'Mix Veg', 89.00),
('itm-w978-23u4', 'Paneer Butter Masala', 220.00),
('itm-k111-xy22', 'Chapathi', 25.00),
('itm-m222-ab33', 'Coffee', 40.00);

SELECT * FROM items;

# inserting values into booking_commercials table

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),

('r45t-b6y78-n8m1', 'bk-11a2b-77kl', 'bl-1b92x-r451', '2021-10-05 13:10:00', 'itm-w978-23u4', 5),
('t67u-k9l02-p3q5', 'bk-11a2b-77kl', 'bl-1b92x-r451', '2021-10-05 13:10:00', 'itm-k111-xy22', 3),

('u78i-l0p34-s6d7', 'bk-22b3c-88mn', 'bl-2c73y-t562', '2021-11-10 16:00:00', 'itm-a07vh-aer8', 2),
('v89o-z1x56-f8g9', 'bk-22b3c-88mn', 'bl-2c73y-t562', '2021-11-10 16:00:00', 'itm-m222-ab33', 3),

('w90p-c2v78-h1j2', 'bk-33c4d-99pq', 'bl-3d84z-u673', '2021-11-18 12:30:00', 'itm-w978-23u4', 2),
('x12a-b3n90-k4l5', 'bk-33c4d-99pq', 'bl-3d84z-u673', '2021-11-18 12:30:00', 'itm-k111-xy22', 1),

('y23s-m4q12-r6t7', 'bk-66f7g-32vw', 'bl-4e95a-v784', '2021-11-25 19:00:00', 'itm-a9e8-q8fu', 5),

('z34d-f5w34-y8u9', 'bk-44d5e-10rs', 'bl-5f06b-w895', '2021-12-02 21:00:00', 'itm-a9e8-q8fu', 4),
('a45g-h6e56-i1o2', 'bk-44d5e-10rs', 'bl-5f06b-w895', '2021-12-02 21:00:00', 'itm-m222-ab33', 2);

SELECT * FROM booking_commercials;

