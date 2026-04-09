USE hotel_db;

# creating the clinics table

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

# creating the customers table

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    `name` VARCHAR(100),
    mobile VARCHAR(15)
);

# creating the clinic_sales table

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

# creating expenses table

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);



# inserting values into clinics table

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'Aarogya Clinic', 'Hyderabad', 'Telangana', 'India'),
('cnc-0100002', 'Sunrise Clinic', 'Vijayawada', 'Andhra Pradesh', 'India'),
('cnc-0100003', 'Care Plus Clinic', 'Guntur', 'Andhra Pradesh', 'India'),
('cnc-0100004', 'LifeCare Clinic', 'Ongole', 'Andhra Pradesh', 'India'),
('cnc-0100005', 'City Health Clinic', 'Warangal', 'Telangana', 'India');

SELECT * FROM clinics;

# inserting values into customer table

INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Vamsi', '9876543210'),
('bk-11a2b-77kl', 'Sudesh', '9123456780'),
('bk-22b3c-88mn', 'Balakrishna', '9988776655'),
('bk-33c4d-99pq', 'Srinadh', '9012345678'),
('bk-44d5e-10rs', 'Bhaskar', '9090909090');

SELECT * FROM customer;

# inserting values into clinic_sales table

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 1200, '2021-09-23 12:03:22', 'sodat'),
('ord-00100-00101', 'bk-11a2b-77kl', 'cnc-0100002', 2500, '2021-10-05 13:10:00', 'walkin'),
('ord-00100-00102', 'bk-22b3c-88mn', 'cnc-0100003', 1800, '2021-11-10 16:00:00', 'partner_app'),
('ord-00100-00103', 'bk-33c4d-99pq', 'cnc-0100004', 2200, '2021-11-18 12:30:00', 'walkin'),
('ord-00100-00104', 'bk-44d5e-10rs', 'cnc-0100005', 900,  '2021-12-02 21:00:00', 'sodat'),
('ord-00100-00105', 'bk-09f3e-95hj', 'cnc-0100001', 1500, '2021-11-25 11:00:00', 'partner_app'),
('ord-00100-00106', 'bk-22b3c-88mn', 'cnc-0100003', 2000, '2021-12-15 10:30:00', 'sodat');

SELECT * FROM clinic_sales;

# insserting values into expenses table

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100002', 'electricity bill', 900, '2021-10-05 08:15:00'),
('exp-0100-00102', 'cnc-0100003', 'staff salary', 1200, '2021-11-10 09:00:00'),
('exp-0100-00103', 'cnc-0100004', 'medical equipment maintenance', 1500, '2021-11-18 10:00:00'),
('exp-0100-00104', 'cnc-0100005', 'cleaning charges', 400, '2021-12-02 11:30:00'),

('exp-0100-00105', 'cnc-0100001', 'lab consumables', 700, '2021-11-25 08:45:00'),
('exp-0100-00106', 'cnc-0100003', 'rent', 1000, '2021-12-15 07:50:00');

SELECT * FROM expenses;

